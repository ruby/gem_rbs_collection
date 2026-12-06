require "active_hash"

class Colour < ActiveHash::Base
  include ActiveHash::Enum

  fields :name, :code
  enum_accessor :name
  enum({ name: [:red, :green, :blue] })

  self.data = [
    { id: 1, name: "red", code: "#ff0000" },
    { id: 2, name: "green", code: "#00ff00" },
    { id: 3, name: "blue", code: "#0000ff" }
  ]
end

class Palette < ActiveHash::Base
  include ActiveHash::Associations
  has_many :colours, class_name: "Colour"
  has_one :primary_colour, class_name: "Colour"
  belongs_to :owner, class_name: "Colour"
end

class Country < ActiveYaml::Base
  include ActiveYaml::Aliases
  set_root_path "config/data"
  set_filename "countries"
  self.process_erb = false
end

class Currency < ActiveJSON::Base
  use_multiple_files
  set_root_path "config/data"
  set_filenames "fiat", "crypto"
end

_ver = ActiveHash::Gem::VERSION #: String
_cols = Colour.column_names #: Array[String]
_fields = Colour.field_names #: Array[Symbol]
_exists = Colour.exists?(1) #: bool
_exists_str = Colour.exists?("1") #: bool
_exists_nil = Colour.exists?(nil) #: bool
_has_qc = Colour.has_query_constraints? #: false
_cpk = Colour.composite_primary_key? #: false

rel_red = Colour.where({ name: "red" }) #: ActiveHash::Relation[Colour]
rel_blue = Colour.where({ name: "blue" }) #: ActiveHash::Relation[Colour]
rel_or = rel_red.or(rel_blue) #: ActiveHash::Relation[Colour]
rel_not = Colour.where.not({ name: "green" }) #: ActiveHash::Relation[Colour]

_cnt = Colour.count #: Integer
_cnt_blk = Colour.count { |c| c.persisted? } #: Integer
_rel_cnt_blk = rel_or.count { |c| c.persisted? } #: Integer

_each_res = Colour.find_each { |c| c.id } #: Array[Colour]
_each_enum = rel_or.find_each #: Enumerator[Colour, Array[Colour]]

_found = Colour.find(1) #: Colour
_found_by = Colour.find_by({ name: "red" }) #: Colour?
_found_by_bang = Colour.find_by!({ name: "red" }) #: Colour
_found_id = Colour.find_by_id(1) #: Colour?
_first = Colour.first #: Colour?
_first_n = Colour.first(2) #: Array[Colour]
_last = Colour.last #: Colour?
_ids = Colour.ids #: Array[untyped]
_plucked = Colour.pluck(:name) #: Array[untyped]
_plucked_multi = Colour.pluck(:id, :name) #: Array[Array[untyped]]
_picked = Colour.pick(:name) #: untyped
_picked_multi = Colour.pick(:id, :name) #: Array[untyped]?
_ordered = rel_not.order(:id) #: ActiveHash::Relation[Colour]

_attrs = _found.attributes #: Hash[Symbol, untyped]
_persisted = _found.persisted? #: bool
_new_rec = _found.new_record? #: bool
_cache = _found.cache_key #: String
_param = _found.to_param #: String?
_saved = _found.save #: true

Country.reload(true)
_multi = Currency.multiple_files? #: bool
_paths = Currency.full_paths #: Array[String]
