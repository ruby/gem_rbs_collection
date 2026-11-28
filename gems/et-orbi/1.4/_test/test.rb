require "et-orbi"

# @type var now: EtOrbi::EoTime
now = EtOrbi.now
now = EtOrbi.now("Asia/Singapore")

# @type var parsed: EtOrbi::EoTime
parsed = EtOrbi.parse("2017-12-13 13:00:00 America/Jamaica")
parsed = EtOrbi.parse("2017-12-13 13:00:00", enable_chronic: false)
parsed = EtOrbi.parse("2017-12-13 13:00:00", { zone: EtOrbi.get_tzone("UTC") })

# @type var made: EtOrbi::EoTime
made = EtOrbi.make_time(Time.now)
made = EtOrbi.make_time(2017, 1, 31, 12, "Europe/Moscow")
made = EtOrbi.make_time(2017, 1, 31)
made = EtOrbi.make_time("2017-01-31 12:00", "Europe/Moscow")
made = EtOrbi.make(3600)
made = EtOrbi::EoTime.make(Date.today)

# @type var tz: TZInfo::Timezone?
tz = EtOrbi.get_tzone("Europe/Vilnius")
tz = EtOrbi.get_tzone(:local)
tz = EtOrbi.determine_local_tzone
tz = EtOrbi::EoTime.local_tzone

# @type var info: String
info = EtOrbi.platform_info

# @type var ref: String
ref = EtOrbi.rweek_ref
EtOrbi.rweek_ref = :sunday

# @type var zone_and_rest: [String, String?]
zone_and_rest = EtOrbi.extract_zone("2017-12-13 13:00:00 America/Jamaica")

eot = EtOrbi::EoTime.new(0, "Europe/Moscow")

# @type var zone: TZInfo::Timezone
zone = eot.zone

# @type var seconds: Float
seconds = eot.seconds

# @type var time: Time
time = eot.to_local_time
time = eot.utc

# @type var str: String
str = eot.to_s
str = eot.strftime("%Y-%m-%d %H:%M:%S %/Z")
str = eot.iso8601(3)

# @type var later: EtOrbi::EoTime
later = eot + 3600
later = eot - 60
later = eot.in_time_zone("Asia/Tokyo")

# @type var delta: Float
delta = later - eot

# @type var date: Date
date = eot.to_date

# @type var wday: Integer
wday = eot.wday

# @type var same: bool
same = eot == later

# @type var added: EtOrbi::EoTime
added = eot.add(60).subtract(30)
