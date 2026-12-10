require "fugit"

# @type var parsed: (Fugit::Cron | Fugit::Duration | EtOrbi::EoTime)?
parsed = Fugit.parse("0 0 1 jan *")
parsed = Fugit.parse("12y12M")
parsed = Fugit.parse("2017-12-12 UTC")
parsed = Fugit.parse("every day at noon")
parsed = Fugit.parse("nada")
parsed = Fugit.parse("0 0 1 jan *", cron: false)

# @type var do_parsed: Fugit::Cron | Fugit::Duration | EtOrbi::EoTime
do_parsed = Fugit.do_parse("0 0 1 jan *")
do_parsed = Fugit.do_parse("1h30m", cron: false)

# @type var cron_opt: Fugit::Cron?
cron_opt = Fugit.parse_cron("0 0 * * sun")
cron_opt = Fugit.parse_cron("~ * * * *", random: false)
cron_opt = Fugit.parse_cronish("every day at noon")
cron_opt = Fugit::Cron.new("0 0 * * sun")
cron_opt = Fugit::Cron.parse("0 0 * * sun")

# @type var cron: Fugit::Cron
cron = Fugit.do_parse_cron("0 12 * * mon#2 Europe/Paris")
cron = Fugit.do_parse_cronish("every day at 12:00")
cron = Fugit::Cron.do_parse("0 0 * * sun")

# @type var cron_s: String
cron_s = cron.to_cron_s
cron_s = cron.original

# @type var tz: TZInfo::Timezone?
tz = cron.timezone

# @type var zone_name: String?
zone_name = cron.zone

# @type var matched: boolish
matched = cron.match?(Time.utc(2024, 6, 1))
matched = cron.match?("2024-06-01 00:00:00")

# @type var next_t: EtOrbi::EoTime
next_t = cron.next_time
next_t = cron.next_time(Time.utc(2024, 6, 1))
next_t = cron.previous_time
next_t = cron.previous_time("2024-06-01")

# @type var iter: Fugit::Cron::CronIterator
iter = cron.next(Time.utc(2024, 6, 1))
iter = cron.prev(Time.utc(2024, 6, 1))

# @type var taken: Array[EtOrbi::EoTime]
taken = iter.take(3)
taken = cron.within(Time.utc(2024, 1, 1)..Time.utc(2024, 6, 1))
taken = cron.within("2024-01-01", "2024-06-01")

# @type var freq: Fugit::Cron::Frequency
freq = cron.brute_frequency(2024)

# @type var freq_s: String
freq_s = freq.to_debug_s

# @type var rough: Integer
rough = cron.rough_frequency

# @type var cron_h: Hash[Symbol, untyped]
cron_h = cron.to_h

# @type var same_cron: bool
same_cron = cron == cron
same_cron = cron.eql?(cron)

# @type var dur_opt: Fugit::Duration?
dur_opt = Fugit.parse_duration("1y2M1d4h")
dur_opt = Fugit.parse_in("1h30m")
dur_opt = Fugit::Duration.new("1h")
dur_opt = Fugit::Duration.parse("P1Y2M1DT4H", iso: true)

# @type var dur: Fugit::Duration
dur = Fugit.do_parse_duration("1y2M1d4h")
dur = Fugit.do_parse_in("1h30m")
dur = Fugit::Duration.do_parse("1h30m")

# @type var dur_s: String
dur_s = dur.to_plain_s
dur_s = dur.to_rufus_s
dur_s = dur.to_iso_s
dur_s = dur.to_long_s
dur_s = dur.to_long_s(oxford: false)
dur_s = Fugit::Duration.to_plain_s("1h30m")
dur_s = Fugit::Duration.to_iso_s("1h30m")
dur_s = Fugit::Duration.to_long_s("1h30m")

# @type var sec: Integer | Float
sec = dur.to_sec

# @type var dur_h: Hash[Symbol, Integer | Float]
dur_h = dur.to_h
dur_h = dur.to_rufus_h

# @type var dur2: Fugit::Duration
dur2 = dur.inflate
dur2 = dur.deflate
dur2 = dur.deflate(month: true, year: true)
dur2 = dur.opposite
dur2 = -dur
dur2 = dur.add(60)
dur2 = dur + dur2
dur2 = dur + "10s"
dur2 = dur.subtract(30)
dur2 = dur - dur2
dur2 = dur.drop_seconds

# @type var dur_time: EtOrbi::EoTime
dur_time = dur.add(Time.utc(2024, 6, 1))
dur_time = dur.subtract(Time.utc(2024, 6, 1))
dur_time = dur.next_time
dur_time = dur.next_time(Time.utc(2024, 6, 1))

# @type var at_opt: EtOrbi::EoTime?
at_opt = Fugit.parse_at("2017-12-12 UTC")
at_opt = Fugit::At.parse("now")

# @type var at_time: EtOrbi::EoTime
at_time = Fugit.do_parse_at("2017-12-12 UTC")
at_time = Fugit::At.do_parse("2017-12-12 UTC")

# @type var nat_opt: Fugit::Cron?
nat_opt = Fugit.parse_nat("every day at noon")
nat_opt = Fugit::Nat.parse("every 17 hours", strict: true)

# @type var nat_multi: Array[Fugit::Cron?]?
nat_multi = Fugit.parse_nat("every day at 16:15 and 18:30", multi: true)

# @type var nat_cron: Fugit::Cron
nat_cron = Fugit.do_parse_nat("every day at noon")
nat_cron = Fugit::Nat.do_parse("every day at noon")

# @type var max_res: [String, Fugit::Cron | Fugit::Duration | EtOrbi::EoTime]?
max_res = Fugit.parse_max("every day at noon hello")

# @type var det_type: ("cron" | "in" | "at")?
det_type = Fugit.determine_type("0 0 * * *")

# @type var fmt: String
fmt = Fugit.isostamp(true, true, false, Time.utc(2024, 6, 1))
fmt = Fugit.time_to_s(Time.utc(2024, 6, 1))
fmt = Fugit.time_to_plain_s(Time.utc(2024, 6, 1), true)
fmt = Fugit.time_to_zone_s(Time.utc(2024, 6, 1))
