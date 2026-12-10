require "ice_cube"

IceCube::VERSION.upcase
IceCube::ONE_DAY + IceCube::ONE_HOUR + IceCube::ONE_MINUTE + IceCube::ONE_SECOND + IceCube::ONE_WEEK
IceCube.compatibility
IceCube.compatibility = 12
IceCube.to_s_time_format.upcase
IceCube.to_s_time_format = "%B %e, %Y"

start_time = Time.utc(2026, 1, 1, 9, 0, 0)
end_time = Time.utc(2026, 1, 1, 10, 0, 0)

# @type var schedule: IceCube::Schedule
schedule = IceCube::Schedule.new(start_time, duration: 3600)
schedule = IceCube::Schedule.new(start_time, end_time: end_time) do |s|
  s.add_recurrence_rule(IceCube::Rule.daily(2).count(5))
end

schedule.start_time.year
schedule.start_time = start_time
schedule.end_time&.year
schedule.end_time = end_time
schedule.duration
schedule.duration = 1800

daily_rule = IceCube::Rule.daily.hour_of_day(9, 17).minute_of_hour(0, 30).second_of_minute(0).count(10)
weekly_rule = IceCube::Rule.weekly(2, :monday).day(:monday, :wednesday, :friday).until(Time.utc(2026, 6, 1))
monthly_rule = IceCube::Rule.monthly.day_of_month(1, 15, -1).by_set_pos(1, -1)
monthly_dow_rule = IceCube::Rule.monthly.day_of_week(monday: [1, -1])
yearly_rule = IceCube::Rule.yearly.month_of_year(:january, :july).day_of_year(1, 100)
hourly_rule = IceCube::Rule.hourly(2).minute_of_hour(15)
minutely_rule = IceCube::Rule.minutely(15).second_of_minute(0)
secondly_rule = IceCube::Rule.secondly(30)

daily_rule.to_s.upcase
daily_rule.to_ical.upcase
daily_rule.to_hash[:rule_type]
daily_rule.to_yaml.upcase
daily_rule.terminating?
daily_rule == weekly_rule
daily_rule.hash

parsed_rule = IceCube::Rule.from_ical(daily_rule.to_ical)
parsed_rule = IceCube::Rule.from_hash(daily_rule.to_hash)
parsed_rule = IceCube::Rule.from_yaml(daily_rule.to_yaml)
parsed_rule.occurrence_count
parsed_rule.until_time

schedule.add_recurrence_rule(weekly_rule)
schedule.remove_recurrence_rule(weekly_rule)
schedule.add_recurrence_rule(monthly_rule)
schedule.add_recurrence_rule(monthly_dow_rule)
schedule.add_recurrence_rule(yearly_rule)
schedule.add_recurrence_rule(hourly_rule)
schedule.add_recurrence_rule(minutely_rule)
schedule.add_recurrence_rule(secondly_rule)
schedule.recurrence_rules.length

schedule.add_recurrence_time(Time.utc(2026, 1, 2, 9, 0, 0))
schedule.recurrence_times.length
schedule.remove_recurrence_time(Time.utc(2026, 1, 2, 9, 0, 0))

schedule.add_exception_time(Time.utc(2026, 1, 3, 9, 0, 0))
schedule.exception_times.length
schedule.remove_exception_time(Time.utc(2026, 1, 3, 9, 0, 0))

schedule.add_exception_rule(IceCube::Rule.weekly.day(:sunday))
schedule.exception_rules.length
schedule.remove_exception_rule(IceCube::Rule.weekly.day(:sunday))

# @type var first_occ: IceCube::Occurrence?
first_occ = schedule.first
# @type var first_three: Array[IceCube::Occurrence]
first_three = schedule.first(3)
first_three.length

# @type var last_occ: IceCube::Occurrence?
last_occ = schedule.last
# @type var last_two: Array[IceCube::Occurrence]?
last_two = schedule.last(2)
last_two&.length

schedule.occurrences(Time.utc(2026, 1, 31)).length
schedule.all_occurrences.length
schedule.all_occurrences_enumerator.take(3).length
schedule.each_occurrence { |occ| occ.start_time.year }
schedule.next_occurrence(start_time)&.start_time
schedule.next_occurrences(3, start_time).length
schedule.previous_occurrence(Time.utc(2026, 2, 1))&.end_time
schedule.previous_occurrences(2, Time.utc(2026, 2, 1)).length
schedule.remaining_occurrences(start_time).length
schedule.remaining_occurrences_enumerator(start_time).take(2).length
schedule.occurrences_between(start_time, Time.utc(2026, 1, 31), spans: true).length

schedule.occurs_at?(start_time)
schedule.occurs_on?(Date.new(2026, 1, 1))
schedule.occurs_between?(start_time, Time.utc(2026, 1, 31))
schedule.occurring_at?(start_time)
schedule.occurring_between?(start_time, Time.utc(2026, 1, 31))
schedule.terminating?
schedule.conflicts_with?(IceCube::Schedule.new(start_time), Time.utc(2026, 1, 31))

schedule.to_s.upcase
ical = schedule.to_ical(true)
yaml = schedule.to_yaml
hash = schedule.to_hash

IceCube::Schedule.from_ical(ical).to_s
IceCube::Schedule.from_yaml(yaml).to_s
IceCube::Schedule.from_hash(hash).to_s
IceCube::Schedule.dump(schedule).upcase
IceCube::Schedule.load(yaml)

if first_occ
  first_occ.start_time.year
  first_occ.end_time.year
  first_occ.first.year
  first_occ.last.year
  first_occ.duration + 1.0
  first_occ.to_time.year
  first_occ.to_range.begin
  first_occ.to_i + 1
  first_occ.to_s.upcase
  first_occ.overnight?
  first_occ.cover?(start_time)
  first_occ.intersects?(first_occ)
end

begin
  raise IceCube::CountExceeded
rescue IceCube::CountExceeded => e
  e.message
end

begin
  raise IceCube::UntilExceeded
rescue IceCube::UntilExceeded => e
  e.message
end
