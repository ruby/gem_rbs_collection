require "database_rewinder"

_version = DatabaseRewinder::VERSION #: String

DatabaseRewinder.init
DatabaseRewinder.database_configuration = {
  "test" => { "adapter" => "sqlite3", "database" => ":memory:" },
  "secondary" => { "adapter" => "sqlite3", "database" => "db/secondary.sqlite3", "host" => "localhost" }
}
_config = DatabaseRewinder.database_configuration

DatabaseRewinder.all = false
DatabaseRewinder.start
DatabaseRewinder.strategy = :truncation

cleaner = DatabaseRewinder["test"] #: DatabaseRewinder::Cleaner
_cleaner_kw = DatabaseRewinder[connection: "secondary"] #: DatabaseRewinder::Cleaner
_cleaner_orm = DatabaseRewinder[:active_record, connection: "test"] #: DatabaseRewinder::Cleaner
_cleaner_hash = DatabaseRewinder[{ connection: "test" }] #: DatabaseRewinder::Cleaner

_db = cleaner.db #: String?
_host = cleaner.host #: String?
_cname = cleaner.connection_name #: (String | Symbol)?
_only = cleaner.only #: Array[String]
_except = cleaner.except #: Array[String]
_inserted = cleaner.inserted_tables #: Array[String]

_cleaners = DatabaseRewinder.cleaners #: Array[DatabaseRewinder::Cleaner]
_cleaned = DatabaseRewinder.clean #: Array[DatabaseRewinder::Cleaner]
_cleaned_single = DatabaseRewinder.clean(multiple: false) #: Array[DatabaseRewinder::Cleaner]
_result = DatabaseRewinder.cleaning { 42 } #: Integer

_manual = DatabaseRewinder::Cleaner.new(
  config: { "database" => ":memory:", "host" => "127.0.0.1" },
  connection_name: "test",
  only: ["users"],
  except: "schema_migrations"
)
_manual_clean = _manual.clean #: Array[String]?
_manual_clean_no_multi = _manual.clean(multiple: false) #: Array[String]?
_manual.strategy = :truncation
