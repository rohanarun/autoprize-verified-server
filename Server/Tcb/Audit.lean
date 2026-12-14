/-
  Server/Tcb/Audit.lean — Machine-Checked Axiom Audit Gate

  CI executes `scripts/check_axioms.sh`, which runs this file through the Lean 4
  kernel and rejects the build if ANY theorem below depends on:
    • sorryAx
    • Lean.ofReduceBool / Lean.trustCompiler (native_decide)
    • any custom user-declared axiom

  Only Lean's standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`)
  are permitted. Every new verified module wired into `Main.lean` MUST add its
  top-level theorems here.
-/

import VerifiedServerCore
import Server.Contracts
import Server.Crypto.Sha256
import Server.Crypto.X25519
import Server.Crypto.ChaCha20Poly1305
import Server.Crypto.Tls13
import Server.Http.Streaming
import Server.Storage.Crc32BstWal
import Server.Auth.Session

-- Core HTTP/1.1 & WAL theorems
#print axioms VerifiedServerCore.encodeWalRecord_size
#print axioms VerifiedServerCore.wal_append_strict_monotonic
#print axioms VerifiedServerCore.appendWalBounded_cap
#print axioms VerifiedServerCore.kv_read_your_own_writes
#print axioms VerifiedServerCore.kv_key_isolation
#print axioms VerifiedServerCore.handleHttp_rejects_cl_te_smuggling
#print axioms VerifiedServerCore.handleHttp_rejects_conflicting_cl
#print axioms VerifiedServerCore.handleHttp_rejects_traversal

-- M1: FIPS 180-4 SHA-256, RFC 2104 HMAC-SHA256, RFC 5869 HKDF-SHA256
#print axioms Server.Crypto.Sha256.sha256_size
#print axioms Server.Crypto.Sha256.hmacSha256_size
#print axioms Server.Crypto.Sha256.hkdfExtract_size
#print axioms Server.Crypto.Sha256.hkdfExpand_size

-- M2: RFC 7748 X25519, RFC 8439 ChaCha20-Poly1305 AEAD, RFC 8446 TLS 1.3 Key Schedule
#print axioms Server.Crypto.X25519.cswap_involution
#print axioms Server.Crypto.X25519.x25519_size
#print axioms Server.Crypto.ChaCha20Poly1305.xorBytes_involution
#print axioms Server.Crypto.ChaCha20Poly1305.chacha20Xor_involution
#print axioms Server.Crypto.ChaCha20Poly1305.aead_roundtrip
#print axioms Server.Crypto.ChaCha20Poly1305.aead_tamper_rejected
#print axioms Server.Crypto.Tls13.tls13ExpandLabel_size
#print axioms Server.Crypto.Tls13.deriveSecret_size

-- M3: RFC 9112 Streaming HTTP/1.1 CRLF Injection Freedom
#print axioms Server.Http.Streaming.sanitizeHeaderValue_no_crlf

-- M4: IEEE 802.3 CRC32-Framed WAL + Verified BST Index
#print axioms Server.Storage.Crc32BstWal.encodeCrcWalRecord_size
#print axioms Server.Storage.Crc32BstWal.bst_read_own_write
#print axioms Server.Storage.Crc32BstWal.bst_key_isolation

-- M5: Constant-Time HMAC-SHA256 Signed Session Tokens
#print axioms Server.Auth.Session.verifySignedToken_roundtrip
#print axioms Server.Auth.Session.verifySignedToken_expired_rejected
#print axioms Server.Auth.Session.verifySignedToken_tampered_rejected
