# Write Ruby code to test the RBS.
# It is type checked by `steep check` command.

require "twitter-text"

# Customizing the regexps, as done by apps such as Mastodon
regexen = Twitter::TwitterText::Regex::REGEXEN
regexen[:valid_url_query_ending_chars] = %r{[a-z0-9_&=#/\-]}i
regexen[:valid_extended_uri] = /#{regexen[:valid_url_preceding_chars]}\w+/

Twitter::TwitterText::Regex[:at_signs].match?("@alice")
Twitter::TwitterText::Regex::REGEXEN.fetch(:valid_url).source
Twitter::TwitterText::Regex::Emoji[:valid_emoji].match?("🍣")
Twitter::TwitterText::Regex.regex_range(0x20, 0x7e).length
Twitter::TwitterText::Regex::TLDS.fetch("generic").first&.length
Twitter::TwitterText::Regex::UNICODE_SPACES.join

text = "@alice #ruby $RBS https://example.com"

# Using the Extractor via `extend`, as done by apps such as Mastodon
module MyExtractor
  extend Twitter::TwitterText::Extractor

  def self.mentions(text)
    extract_mentions_or_lists_with_indices(text).map { |entity| entity[:screen_name] }
  end
end
MyExtractor.mentions(text)

extractor = Twitter::TwitterText::Extractor
entities = extractor.extract_entities_with_indices(text, extract_url_without_protocol: false)
extractor.remove_overlapping_entities(entities).size
extractor.extract_mentioned_screen_names(text).first&.upcase
extractor.extract_mentioned_screen_names_with_indices(text) { |screen_name, start, finish| screen_name * (finish - start) }
extractor.extract_mentions_or_lists_with_indices(text) { |screen_name, list_slug, start, _| screen_name + list_slug + start.to_s }
extractor.extract_reply_screen_name(text)&.upcase
extractor.extract_urls(text).first&.length
extractor.extract_urls_with_indices(text, extract_url_without_protocol: true) { |url, start, finish| url[start...finish] }
extractor.extract_hashtags(text) { |hashtag| hashtag.upcase }
extractor.extract_hashtags_with_indices(text, check_url_overlap: false).size
extractor.extract_cashtags(text).size
extractor.extract_cashtags_with_indices(text) { |cashtag, _, _| cashtag.downcase }
extractor.extract_emoji_with_indices("🍣").size
extractor.is_valid_emoji("🍣") && extractor.is_valid_domain(10, "example.com", "https")
text.codepoint_length + text.to_codepoint_a.size

autolink = Twitter::TwitterText::Autolink
autolink.auto_link(text).length
autolink.auto_link(text, suppress_no_follow: true, target_blank: true) { |s| s.upcase }.length
autolink.auto_link_entities(text, entities, hashtag_url_base: "/tags/").length
autolink.auto_link_usernames_or_lists(text) { |name| name.downcase }.length
autolink.auto_link_hashtags(text).length
autolink.auto_link_cashtags(text).length
autolink.auto_link_urls(text).length
autolink.auto_link_with_json(text, { "hashtags" => [{ "text" => "ruby", "indices" => [7, 12] }] }).length
Twitter::TwitterText::Autolink::DEFAULT_OPTIONS.fetch(:hashtag_class).length

rewritten = Twitter::TwitterText::Rewriter.rewrite_entities(text, entities) do |entity, codepoints|
  codepoints.join + entity.size.to_s
end
rewritten.length

Twitter::TwitterText::HitHighlighter.hit_highlight("test hit here", [[5, 8]], tag: "strong").length

config = Twitter::TwitterText::Configuration.default_configuration
config.version&.succ
config.max_weighted_tweet_length&.succ
config.ranges&.each { |range| range.contains?(range.start) && range.end + range.weight }
Twitter::TwitterText::Configuration.configuration_from_file(Twitter::TwitterText::Configuration::CONFIG_V2)&.scale
custom = Twitter::TwitterText::Configuration.new(maxWeightedTweetLength: 500, scale: 100)
Twitter::TwitterText::Configuration.default_configuration = custom
Twitter::TwitterText::WeightedRange.new(start: 0, end: 4351, weight: 100).contains?(65)

validation = Twitter::TwitterText::Validation
result = validation.parse_tweet(text, config: custom)
result[:weighted_length]
result[:valid]
Twitter::TwitterText::Validation::ParseResults.empty.size
validation.contains_invalid?(text)
validation.valid_username?("@alice")
validation.valid_list?("@alice/list")
validation.valid_hashtag?("#ruby")
validation.valid_url?("https://example.com", true, false)
validation.tweet_length(text, short_url_length: 23).succ
validation.tweet_invalid?(text)
validation.valid_tweet_text?(text)
