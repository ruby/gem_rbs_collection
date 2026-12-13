require "stringio"
require "tty-spinner"

io = StringIO.new

spinner = TTY::Spinner.new("[:spinner] Loading :title ...", format: :dots, output: io, hide_cursor: true, clear: false, success_mark: "+", error_mark: "x", interval: 20)
spinner.message.upcase
spinner.format
spinner.hide_cursor
spinner.output.print("ok")
spinner.tokens
spinner.interval
spinner.row

spinner.on(:spin) { nil }
       .on(:done) { nil }
       .on(:success) { nil }
       .on(:error) { nil }

spinner.update(title: "assets")
spinner.update({ title: "bundles" })
spinner.start
spinner.spin
spinner.spinning?
spinner.done?
spinner.success?
spinner.error?
spinner.duration
spinner.clear_line
spinner.stop("finished")
spinner.reset

spinner.auto_spin
spinner.pause
spinner.paused?
spinner.resume
spinner.join(0.01)
spinner.kill

spinner.job { |sp| sp.update(title: "job") }
spinner.job?
spinner.execute_job
spinner.run("done") { |sp| sp.update(title: "running") }

spinner2 = TTY::Spinner.new(output: io, frames: %w[- |])
spinner2.success("ok")

spinner3 = TTY::Spinner.new("[:spinner]", { output: io, format: "classic" })
spinner3.error("failed")

TTY::Spinner::VERSION.upcase
TTY::Spinner::TICK.length
TTY::Spinner::CROSS.length
TTY::Spinner::ECMA_CSI.length
TTY::Spinner::MATCHER.source
TTY::Spinner::CURSOR_LOCK.synchronize { 1 }
TTY::Formats::FORMATS[:classic]

begin
  TTY::Spinner.new(output: io).join
rescue TTY::Spinner::NotSpinningError => e
  e.message
end

multi = TTY::Spinner::Multi.new("[:spinner] top", output: io, style: { top: "+ ", middle: "| ", bottom: "` " })
multi.rows + 1
multi.empty?
multi.length
multi.line_inset(1).length
multi.top_spinner.message

sp1 = multi.register("[:spinner] one") { |sp| sp.success("done") }
sp2 = multi.register(TTY::Spinner.new("[:spinner] two", output: io))
sp1.row
sp2.done?

multi.each { |sp| sp.message }
multi.each.to_a
multi.next_row

multi.on(:spin) { nil }
     .on(:done) { nil }
     .on(:success) { nil }
     .on(:error) { nil }

multi.spin
multi.auto_spin
multi.pause
multi.resume
multi.done?
multi.success?
multi.error?
multi.stop
multi.success
multi.error

TTY::Spinner::Multi::DEFAULT_INSET[:top].length
