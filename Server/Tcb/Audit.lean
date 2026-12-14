/-
  Server/Tcb/Audit.lean — Machine-Checked Axiom Audit Gate (All 5 Tiers)

  CI executes `scripts/check_axioms.sh`, which runs this file through the Lean 4
  kernel and rejects the build if ANY theorem below depends on:
    • sorryAx
    • Lean.ofReduceBool / Lean.trustCompiler (native_decide)
    • any custom user-declared axiom

  Only Lean's standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`)
  are permitted.
-/

import VerifiedServerCore
import Server.Contracts
import Server.App.Autoprize
import Server.Crypto.Sha256
import Server.Crypto.X25519
import Server.Crypto.Ed25519
import Server.Crypto.X509Der
import Server.Crypto.ChaCha20Poly1305
import Server.Crypto.Tls13
import Server.Crypto.Tls13Handshake
import Server.Http.Streaming
import Server.Http.Http2
import Server.Net.Quic
import Server.Storage.Crc32BstWal
import Server.Auth.Session
import Server.Tcb.Sel4Isolation
import Server.Composition

-- Core HTTP/1.1 & WAL theorems
#print axioms VerifiedServerCore.encodeWalRecord_size
#print axioms VerifiedServerCore.wal_append_strict_monotonic
#print axioms VerifiedServerCore.appendWalBounded_cap
#print axioms VerifiedServerCore.kv_read_your_own_writes
#print axioms VerifiedServerCore.kv_key_isolation
#print axioms VerifiedServerCore.handleHttp_rejects_cl_te_smuggling
#print axioms VerifiedServerCore.handleHttp_rejects_conflicting_cl
#print axioms VerifiedServerCore.handleHttp_rejects_traversal

-- Tier 1: Self-Hosting AutoPrize (OAuth2, Leaderboard Deduplication, F1 Scoring, Session Auth)
#print axioms Server.App.Autoprize.oauth_revoke_removes_all_user_sessions
#print axioms Server.App.Autoprize.bestByAuthor_optimal
#print axioms Server.App.Autoprize.pointsFor_monotone
#print axioms Server.Auth.Session.verifySignedToken_roundtrip
#print axioms Server.Auth.Session.verifySignedToken_expired_rejected
#print axioms Server.Auth.Session.verifySignedToken_tampered_rejected

-- Tier 2: Real Wire Crypto & Native TLS 1.3 (SHA-256/512, HMAC, HKDF, X25519, Ed25519, X.509, ChaCha20-Poly1305, Handshake)
#print axioms Server.Crypto.Sha256.sha256_size
#print axioms Server.Crypto.Sha256.hmacSha256_size
#print axioms Server.Crypto.Sha256.hkdfExtract_size
#print axioms Server.Crypto.Sha256.hkdfExpand_size
#print axioms Server.Crypto.X25519.cswap_involution
#print axioms Server.Crypto.X25519.x25519_size
#print axioms Server.Crypto.Ed25519.sha512_size
#print axioms Server.Crypto.Ed25519.ed25519PublicKey_size
#print axioms Server.Crypto.Ed25519.ed25519Sign_size
#print axioms Server.Crypto.X509Der.derTlv_nonempty
#print axioms Server.Crypto.ChaCha20Poly1305.xorBytes_involution
#print axioms Server.Crypto.ChaCha20Poly1305.chacha20Xor_involution
#print axioms Server.Crypto.ChaCha20Poly1305.aead_roundtrip
#print axioms Server.Crypto.ChaCha20Poly1305.aead_tamper_rejected
#print axioms Server.Crypto.Tls13.tls13ExpandLabel_size
#print axioms Server.Crypto.Tls13.deriveSecret_size
#print axioms Server.Crypto.Tls13Handshake.wrapHandshakeMsg_header

-- Tier 3: HTTP/1.1 Streaming, HTTP/2 HPACK, QUIC, CRC32-WAL + BST Storage
#print axioms Server.Http.Streaming.sanitizeHeaderValue_no_crlf
#print axioms Server.Http.Http2.encodeFrame_size
#print axioms Server.Http.Http2.evictToFit_bound
#print axioms Server.Net.Quic.encodeVarInt_small_size
#print axioms Server.Storage.Crc32BstWal.encodeCrcWalRecord_size
#print axioms Server.Storage.Crc32BstWal.bst_read_own_write
#print axioms Server.Storage.Crc32BstWal.bst_key_isolation

-- Tier 4 & Tier 5: Full-Stack Composition & seL4 Isolation
#print axioms Server.Tcb.Sel4Isolation.mapPageSafe_preserves
#print axioms Server.Composition.end_to_end_verified_stack
