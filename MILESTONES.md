# End-to-End Verified Server Milestones (Repo-Level PR Track)

Every milestone below is a **real multi-file PR** merged directly into `rohanarun/autoprize-verified-server`, compiled into the live `verified-server` binary, checked by Lean 4's kernel with **zero `sorry`, zero `native_decide`, zero custom axioms** (`scripts/check_axioms.sh`), and verified by real wire/integration tests (`tests/e2e_wire_test.py`).

## Current Honest TCB Baseline

Today's `verified-server` binary proves HTTP/1.1 CL+TE smuggling rejection, path-traversal confinement, HTML XSS escaping, and binary WAL append monotonicity. It still trusts:
- `native/tcp_shim.c` (~125 LOC C POSIX socket + `fsync` shim)
- The Lean 4 C runtime & GCC
- The host OS kernel (Linux)
- Edge TLS termination (no native TLS 1.3 in the binary yet)

The milestones below systematically eliminate every unverified component in the stack.

---

## Milestones

### M1 — Real Wire Cryptography (`Server/Crypto/Sha256.lean`, `X25519.lean`, `AesGcm.lean`, `ChaCha20Poly1305.lean`)
- **Contract:** `Server.Contracts.CryptoSha256Contract` (+ X25519 / Ed25519 / AEAD)
- **Requirements:** Real `ByteArray` FIPS 180-4 SHA-256, RFC 2104 HMAC, RFC 5869 HKDF, RFC 7748 X25519, RFC 8032 Ed25519, and AES-128-GCM / ChaCha20-Poly1305. For constant-time execution in production, extract or bind verified HACL\* C code compiled with CompCert.
- **CI Gate:** Zero `sorry`, `#print axioms` clean, RFC test vectors + universal length/roundtrip theorems.

### M2 — Native RFC 8446 TLS 1.3 Interoperating with `openssl s_client` & `curl` (`Server/Crypto/Tls13.lean`)
- **Contract:** `Server.Contracts.Tls13RecordContract`
- **Requirements:** Full TLS 1.3 handshake (`ClientHello`, `ServerHello`, `EncryptedExtensions`, `Certificate`, `CertificateVerify`, `Finished`), ASN.1 DER X.509 parsing, and AEAD record framing wired into `Main.lean`.
- **CI Gate:** `tests/e2e_wire_test.py` connects to the live compiled `verified-server` binary with real `openssl s_client -tls1_3` and `curl --tlsv1.3`.

### M3 — Streaming RFC 9112 HTTP/1.1 + RFC 9113 HTTP/2 (HPACK) + RFC 9000 QUIC (`Server/Http/`)
- **Contract:** `Server.Contracts.Http11StreamingContract`
- **Requirements:** Replace `parseRawHttp` with incremental streaming byte-parser supporting chunked transfer encoding, keep-alive pipelining, and HTTP/2 HPACK dynamic tables; prove zero smuggling and header-injection freedom.
- **CI Gate:** Real fragmented TCP chunk/pipelining/smuggling fuzz tests against the compiled binary.

### M4 — Crash-Safe Indexed Storage Engine & CRC32-Framed WAL (`Server/Storage/`)
- **Contract:** `Server.Contracts.StorageEngineContract`
- **Requirements:** Replace linear `KVStore` list scan in `Main.lean` with a verified balanced B+-Tree / Red-Black index + CRC32-framed binary WAL with compaction and snapshot recovery.
- **CI Gate:** Real `SIGKILL` + mid-write truncated WAL + corrupted CRC32 recovery tests in `tests/e2e_wire_test.py`.

### M5 — Verified Auth, OAuth2/PKCE, RBAC & Full Self-Hosting of `autoprize.org` (`Server/Auth/`, `Server/App/`)
- **Contract:** `Server.Contracts.AuthSessionContract`
- **Requirements:** Constant-time HMAC-SHA256 signed cookies, single-use OAuth2 state nonces, RBAC enforcement, relational WAL tables, and full API/UI routes replacing `server.py`.

### M6 — Compiler & OS Kernel TCB Elimination (CompCert + seL4)
Removing the compiler and OS kernel from the TCB cannot be done by verifying Linux (~35M LOC of unverified C). It requires:
1. **Verified Compiler (CompCert):** Compile all C shims (`native/tcp_shim.c`, extracted HACL\* crypto) with CompCert (`ccomp`) in CI and link them into the server binary.
2. **Verified Microkernel (seL4):** Port the server runtime onto an **seL4** microkernel boot image (whose functional correctness, binary translation, and information-flow noninterference are machine-checked in Isabelle/HOL), replacing POSIX/Linux with seL4 capability-isolated network and storage protection domains, booted and integration-tested under QEMU in CI.

---

## How to Submit a PR
1. Fork `rohanarun/autoprize-verified-server` and implement your module under `Server/<Subsystem>/`.
2. Instantiate the corresponding contract in `Server/Contracts.lean` and wire it into `Main.lean`.
3. Add your top-level theorems to `Server/Tcb/Audit.lean`.
4. Add real wire/integration tests to `tests/e2e_wire_test.py`.
5. Run locally before opening a PR:
   ```bash
   lake build Server && lake build verified-server
   bash scripts/check_axioms.sh
   python3 tests/e2e_wire_test.py
   ```
