/-
  Server/Contracts.lean — Formal PR Milestone Contracts for autoprize-verified-server

  Contributors advancing a real end-to-end milestone MUST:
    1. Implement the executable ByteArray / IO module under `Server/<Subsystem>/`.
    2. Provide a zero-sorry, zero-custom-axiom proof instantiating the corresponding
       contract structure below.
    3. Wire the executable implementation into `Main.lean` so the compiled
       `verified-server` binary actually executes it on real TCP/HTTP/disk traffic.
    4. Pass `scripts/check_axioms.sh` AND `tests/e2e_wire_test.py` in CI.
-/

namespace Server.Contracts

/-- M1: Real FIPS 180-4 SHA-256 + RFC 2104 HMAC-SHA256 + RFC 5869 HKDF-SHA256
    over executable `ByteArray`s, wired into auth/session & TLS key schedule. -/
structure CryptoSha256Contract where
  sha256 : ByteArray → ByteArray
  hmacSha256 : ByteArray → ByteArray → ByteArray
  hkdfExtract : ByteArray → ByteArray → ByteArray
  hkdfExpand : ByteArray → ByteArray → Nat → ByteArray
  sha256_size : ∀ msg, (sha256 msg).size = 32
  hmac_size : ∀ key msg, (hmacSha256 key msg).size = 32
  hkdf_extract_size : ∀ salt ikm, (hkdfExtract salt ikm).size = 32
  hkdf_expand_size : ∀ prk info len, len ≤ 255 * 32 → (hkdfExpand prk info len).size = len

/-- M2: Real RFC 8446 TLS 1.3 Wire Record Layer + Handshake Key Schedule.
    Must interoperate with real `openssl s_client` / `curl` in `tests/e2e_wire_test.py`. -/
structure Tls13RecordContract where
  encryptRecord : ByteArray → ByteArray → UInt64 → UInt8 → ByteArray → Option ByteArray
  decryptRecord : ByteArray → ByteArray → UInt64 → ByteArray → Option (UInt8 × ByteArray)
  roundtrip : ∀ key iv seq ctype pt ct,
    key.size = 16 ∨ key.size = 32 →
    iv.size = 12 →
    pt.size ≤ 16384 →
    encryptRecord key iv seq ctype pt = some ct →
    decryptRecord key iv seq ct = some (ctype, pt)

/-- M3: Real RFC 9112 Streaming HTTP/1.1 Parser + Chunked Framing + Anti-Smuggling.
    Replaces `parseRawHttp` in `Main.lean` with incremental byte-stream parsing. -/
structure Http11StreamingContract (Req : Type) where
  parseHead : ByteArray → Option (Req × ByteArray)
  hasCLAndTE : Req → Bool
  hasConflictingCL : Req → Bool
  rejects_smuggling : ∀ raw req rest,
    parseHead raw = some (req, rest) →
    hasCLAndTE req = false ∧ hasConflictingCL req = false

/-- M4: Crash-Safe Indexed Storage Engine + CRC32-Framed Binary WAL.
    Replaces linear `KVStore` list scan in `Main.lean` with a verified balanced index
    refined to crash-truncated disk WAL bytes. -/
structure StorageEngineContract (Index : Type) where
  empty : Index
  put : Index → ByteArray → ByteArray → Index
  get : Index → ByteArray → Option ByteArray
  encodeRecord : ByteArray → ByteArray → ByteArray
  replayWal : ByteArray → Index
  read_own_write : ∀ idx k v, get (put idx k v) k = some v
  key_isolation : ∀ idx k1 k2 v, k1 ≠ k2 → get (put idx k1 v) k2 = get idx k2
  wal_append_roundtrip : ∀ (log : ByteArray) k v,
    get (replayWal (ByteArray.mk (log.data ++ (encodeRecord k v).data))) k = some v

/-- M5: Real Constant-Time HMAC-Signed Session Auth + Single-Use OAuth2 PKCE State. -/
structure AuthSessionContract (State : Type) where
  init : State
  issueToken : ByteArray → Nat → Nat → ByteArray
  verifyToken : ByteArray → Nat → ByteArray → Option Nat
  token_roundtrip : ∀ secret uid exp now,
    secret.size ≥ 32 →
    now ≤ exp →
    verifyToken secret now (issueToken secret uid exp) = some uid
  expired_rejected : ∀ secret uid exp now,
    now > exp →
    verifyToken secret now (issueToken secret uid exp) = none

end Server.Contracts
