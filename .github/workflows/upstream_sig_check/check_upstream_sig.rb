# frozen_string_literal: true

require 'open3'
require 'timeout'
require 'tmpdir'
require 'zlib'
require 'rubygems/package'

module UpstreamSigCheck
  GEM_NAME = /\A[A-Za-z0-9][A-Za-z0-9._-]*\z/
  VERSION_DIR = /\A\d+(\.\d+)*\z/
  MAX_ANNOTATIONS = 10
  MAX_ENTRIES = 20
  TIMEOUT_SECONDS = 420
  CONTRIBUTING = 'https://github.com/ruby/gem_rbs_collection/blob/main/docs/CONTRIBUTING.md'

  Finding = Struct.new(:gem, :version, :kind, :dir, :entries, keyword_init: true)

  class Checker
    def initialize(base_sha:, summary_path:)
      @base_sha = base_sha
      @summary_path = summary_path
      @findings = []
      @skips = []
    end

    def run
      @paths = changed_paths
      begin
        Timeout.timeout(TIMEOUT_SECONDS) { new_gems.each { |name, dirs| check_gem(name, dirs) } }
      rescue Timeout::Error
        skip('upstream sig check', "stopped after #{TIMEOUT_SECONDS} seconds")
      end
      report
    end

    private

    def git(*args)
      Open3.capture3('git', *args)
    end

    def changed_paths
      out, err, status = git('diff', '--name-only', '-z', @base_sha, 'HEAD')
      raise "git diff failed: #{err}" unless status.success?

      out.split("\0").reject(&:empty?)
    end

    def new_gems
      names = @paths.filter_map { |p| p.split('/')[1] if p.start_with?('gems/') && p.count('/') >= 2 }.uniq.sort
      names.grep(GEM_NAME).filter_map do |name|
        _, _, status = git('cat-file', '-e', "#{@base_sha}:gems/#{name}")
        next if status.success?

        dirs = @paths.filter_map { |p| p.split('/')[2] if p.start_with?("gems/#{name}/") && p.count('/') >= 3 }
        [name, dirs.uniq.grep(VERSION_DIR).sort_by { |d| Gem::Version.new(d) }]
      end
    end

    def check_gem(name, dirs)
      @analyzed = {}
      latest = fetch_and_analyze(name, nil)
      latest_version, latest_entries = latest
      series_versions = []
      dirs.each do |dir|
        req = "~> #{dir}.0"
        series =
          if latest && Gem::Requirement.new(req).satisfied_by?(Gem::Version.new(latest_version))
            latest
          else
            fetch_and_analyze(name, req)
          end
        next if series.nil?

        version, entries = series
        series_versions << version
        next if entries.empty? || @findings.any? { |f| f.gem == name && f.version == version }

        @findings << Finding.new(gem: name, version: version, kind: :series, dir: dir, entries: entries)
      end

      return if latest.nil? || latest_entries.empty? || series_versions.include?(latest_version)

      @findings << Finding.new(gem: name, version: latest_version, kind: :latest, dir: dirs.first,
                               entries: latest_entries)
    end

    def fetch_and_analyze(name, req)
      label = req ? "#{name} (#{req})" : "#{name} (latest)"
      Dir.mktmpdir('upstream_sig_check') do |tmp|
        args = ['gem', 'fetch', name, '--platform', 'ruby']
        args += ['-v', req] if req
        _, err, status = Open3.capture3(*args, chdir: tmp)
        unless status.success?
          skip(label, "gem fetch failed: #{err.lines.first&.strip}")
          return nil
        end

        gems = Dir.glob(File.join(tmp, '*.gem'))
        unless gems.size == 1
          skip(label, "expected one .gem but got #{gems.size}")
          return nil
        end

        version = File.basename(gems.first, '.gem').delete_prefix("#{name}-")
        unless version.match?(VERSION_DIR)
          skip(label, 'could not determine a stable version from the file name')
          return nil
        end

        @analyzed[version] ||= sig_entries(gems.first)
        puts "#{label}: #{version}, sig/ entries: #{@analyzed[version].size}"
        [version, @analyzed[version]]
      end
    end

    def skip(label, reason)
      line = "#{label}: #{reason}".gsub(/[[:cntrl:]]/, ' ')
      @skips << line
      puts "skip #{line}"
    end

    def sig_entries(gem_path)
      entries = []
      File.open(gem_path, 'rb') do |io|
        Gem::Package::TarReader.new(io).each do |outer|
          next unless outer.full_name == 'data.tar.gz'

          Gem::Package::TarReader.new(Zlib::GzipReader.new(outer)).each do |inner|
            name = inner.full_name.dup.force_encoding(Encoding::UTF_8).scrub.delete_prefix('./')
            next unless name == 'sig' || name.start_with?('sig/')
            next if name.match?(/[[:cntrl:]]/)

            entries << name
            break if entries.size >= MAX_ENTRIES
          end
          break
        end
      end
      entries
    end

    def message(finding)
      lead =
        if finding.kind == :series
          "#{finding.gem} #{finding.version} bundles sig/, so rbs collection uses the bundled sig instead of the RBS in this repository by default."
        else
          "The latest version of #{finding.gem}, #{finding.version}, bundles sig/. The RBS added here is only meaningful for older versions that do not bundle sig."
        end
      "#{lead} Consider improving the sig in the upstream gem instead. " \
        'If you have a reason to add the RBS here anyway, you can ignore this warning. ' \
        'Users can still use the RBS in this repository by specifying `source:` for the gem in rbs_collection.yaml. ' \
        "See #{CONTRIBUTING}"
    end

    def annotation_file(finding)
      prefix = finding.dir ? "gems/#{finding.gem}/#{finding.dir}/" : "gems/#{finding.gem}/"
      files = @paths.select { |p| p.start_with?(prefix) }.sort
      files.find { |p| p.end_with?('.rbs') } || files.first || prefix.chomp('/')
    end

    # https://github.com/actions/toolkit/blob/main/packages/core/src/command.ts
    def escape_data(str)
      str.gsub('%', '%25').gsub("\r", '%0D').gsub("\n", '%0A')
    end

    def escape_property(str)
      escape_data(str).gsub(':', '%3A').gsub(',', '%2C')
    end

    def report
      @findings.first(MAX_ANNOTATIONS).each do |f|
        puts "::warning file=#{escape_property(annotation_file(f))},line=1,title=#{escape_property('Upstream gem bundles sig/')}::#{escape_data(message(f))}"
      end
      write_summary
    end

    def write_summary
      return if @findings.empty? && @skips.empty?
      return unless @summary_path

      lines = ['## Upstream sig check', '']
      @findings.each do |f|
        longest = f.entries.flat_map { |e| e.scan(/`+/).map(&:size) }.max || 0
        fence = '`' * [3, longest + 1].max
        lines << "### #{f.gem} #{f.version}" << '' << message(f) << '' << "Entries under `sig/` (up to #{MAX_ENTRIES}):" << ''
        lines << fence << f.entries << fence << ''
      end
      unless @skips.empty?
        lines << '### Skipped' << ''
        @skips.each { |s| lines << "- #{s}" }
      end
      File.write(@summary_path, "#{lines.join("\n")}\n", mode: 'a')
    end
  end
end

begin
  UpstreamSigCheck::Checker.new(base_sha: ENV.fetch('BASE_SHA'), summary_path: ENV['GITHUB_STEP_SUMMARY']).run
rescue StandardError, ScriptError => e
  puts "upstream sig check failed: #{e.class}: #{e.message.gsub(/[[:cntrl:]]/, ' ')}"
end
exit 0
