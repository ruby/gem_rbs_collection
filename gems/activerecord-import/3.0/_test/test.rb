require "active_record"
require "activerecord-import"
require "activerecord-import/version"

class Book < ActiveRecord::Base
end

_version = ActiveRecord::Import::VERSION #: String
_base = ActiveRecord::Import.base_adapter("postgis") #: String
_skip = ActiveRecord::Import.skip_aliases? #: bool

_supports = Book.supports_import? #: bool
_supports_dup = Book.supports_on_duplicate_key_update? #: bool
_supports_pk = Book.supports_setting_primary_key_of_imported_objects? #: bool

# @type var books: Array[Book]
books = [Book.new]

res1 = Book.import(books) #: ActiveRecord::Import::Result
_failed = res1.failed_instances #: Array[untyped]
_inserts = res1.num_inserts #: Integer
_ids = res1.ids #: Array[untyped]
_results = res1.results #: Array[untyped]?
_affected = res1.affected_rows #: Integer?

columns = [:title, :author]
values = [["Book1", "Author1"], ["Book2", "Author2"]]

_res2 = Book.import(columns, values, validate: false, batch_size: 100, on_duplicate_key_ignore: true) #: ActiveRecord::Import::Result
_res3 = Book.import(columns, values, on_duplicate_key_update: :all, no_returning: true) #: ActiveRecord::Import::Result
_res4 = Book.import(columns, values, on_duplicate_key_update: { conflict_target: [:title], columns: [:author] }) #: ActiveRecord::Import::Result
_res5 = Book.import!(books, recursive: true, validate_uniqueness: true) #: ActiveRecord::Import::Result
_res6 = Book.bulk_import([{ title: "Book1", author: "Author1" }], timestamps: false) #: ActiveRecord::Import::Result
_res7 = Book.bulk_import!(books, all_or_none: true) #: ActiveRecord::Import::Result

_synced = Book.synchronize(books) #: Array[Book]?
_synced_keys = Book.synchronize(books, [:title]) #: Array[Book]?

_validator = ActiveRecord::Import::Validator.new({ validate_uniqueness: true })
_valid = _validator.valid_model?(Book.new) #: bool
_skip_uniq = ActiveRecord::Import::Validator.skip_uniqueness? #: bool

_err = ActiveRecord::Import::MissingColumnError.new(:title, 0)
_err.message
