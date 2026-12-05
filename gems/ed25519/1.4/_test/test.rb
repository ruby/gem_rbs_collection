require "ed25519"

_version = Ed25519::VERSION #: String
_key_size = Ed25519::KEY_SIZE #: Integer
_sig_size = Ed25519::SIGNATURE_SIZE #: Integer
_provider = Ed25519.provider
_self_test = Ed25519.self_test #: nil

signing_key = Ed25519::SigningKey.generate #: Ed25519::SigningKey
_valid = Ed25519.validate_key_bytes(signing_key.to_bytes) #: true
_seed = signing_key.seed #: String
_keypair = signing_key.keypair #: String
_bytes = signing_key.to_bytes #: String
_str = signing_key.to_str #: String
_insp = signing_key.inspect #: String

from_kp = Ed25519::SigningKey.from_keypair(_keypair) #: Ed25519::SigningKey
from_seed = Ed25519::SigningKey.new(_seed) #: Ed25519::SigningKey

sig = signing_key.sign("hello world") #: String
verify_key = from_kp.verify_key #: Ed25519::VerifyKey
_vk_bytes = verify_key.to_bytes #: String
_vk_str = verify_key.to_str #: String
_vk_insp = verify_key.inspect #: String

verify_key_copy = Ed25519::VerifyKey.new(_vk_bytes) #: Ed25519::VerifyKey
_ok = verify_key_copy.verify(sig, "hello world") #: true
_sig2 = from_seed.sign("test") #: String
