require "lockbox"
require "stringio"

Lockbox::VERSION.upcase

begin
  raise Lockbox::DecryptionError, "failed"
rescue Lockbox::Error => e
  # @type var err: StandardError
  err = e
  err.message.upcase
end

begin
  raise Lockbox::PaddingError, "invalid padding"
rescue Lockbox::Error => e
  # @type var pad_err: StandardError
  pad_err = e
  pad_err.message.upcase
end

# @type var key: String
key = Lockbox.generate_key
# @type var prev_key: String
prev_key = Lockbox.generate_key

Lockbox.master_key = key
Lockbox.master_key&.bytesize
Lockbox.default_options = { encode: true }
Lockbox.default_options[:encode]
Lockbox.encode_attributes = true
Lockbox.encode_attributes

# @type var attr_key: String
attr_key = Lockbox.attribute_key(table: "users", attribute: :email)
attr_key = Lockbox.attribute_key(table: :users, attribute: "email", master_key: key, encode: false)
Lockbox.to_hex(attr_key).bytesize

# @type var key_pair: { encryption_key: String, decryption_key: String }
key_pair = Lockbox.generate_key_pair
key_pair[:encryption_key].bytesize
key_pair[:decryption_key].bytesize

# @type var padded: String
padded = Lockbox.pad("secret", size: 16)
Lockbox.unpad(padded, size: 16).bytesize
Lockbox.pad!(+"secret", size: 16).bytesize
Lockbox.unpad!(padded.dup, size: 16).bytesize

# @type var lockbox: Lockbox::Encryptor
lockbox = Lockbox.new(key: key, encode: true, padding: true, associated_data: "aad")
lockbox = Lockbox.new(
  key: key,
  algorithm: "aes-gcm",
  encode: true,
  previous_versions: [{ key: prev_key }]
)

# @type var ciphertext: String
ciphertext = lockbox.encrypt("hello")
ciphertext = lockbox.encrypt("hello", associated_data: "ctx")
lockbox.decrypt(ciphertext, associated_data: "ctx").bytesize
lockbox.decrypt_str(ciphertext, associated_data: "ctx").upcase

# @type var encrypted_io: Lockbox::IO
encrypted_io = lockbox.encrypt_io(StringIO.new("file contents"))
encrypted_io.original_filename = "secret.txt"
encrypted_io.content_type = "text/plain"
encrypted_io.original_filename&.upcase
encrypted_io.content_type&.upcase

# @type var decrypted_io: Lockbox::IO
decrypted_io = lockbox.decrypt_io(encrypted_io)
decrypted_io.read&.bytesize

# @type var box: Lockbox::Box
box = Lockbox::Box.new(key: key, algorithm: "aes-gcm", padding: 16, associated_data: "aad")
box_ct = box.encrypt("secret")
box.decrypt(box_ct).bytesize
box.inspect.upcase

# @type var raw_key: String
raw_key = Lockbox::Utils.decode_key(key)
# @type var aes: Lockbox::AES_GCM
aes = Lockbox::AES_GCM.new(raw_key)
aes.nonce_bytes + 1
aes.inspect.upcase

# @type var kg: Lockbox::KeyGenerator
kg = Lockbox::KeyGenerator.new(key)
kg.attribute_key(table: :users, attribute: :email).bytesize

class SampleModel
  extend Lockbox::Model
  extend Lockbox::Model::Attached

  has_encrypted :email, type: :string, migrating: true
  has_encrypted "ssn", "phone", padding: true, encode: true
  encrypts_attached :avatar, :document, key: Lockbox.generate_key
end

SampleModel.lockbox_attributes[:email]
SampleModel.lockbox_attachments[:avatar]

Lockbox.migrate(SampleModel, batch_size: 500, restart: false)
Lockbox.rotate(SampleModel, attributes: [:email], batch_size: 500)
Lockbox.encrypts_action_text_body(key: key)
