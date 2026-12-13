# Honest Roadmap: End-to-End Formally Verified Server

This document states clearly what is **actually verified today**, what remains in the **Trusted Computing Base (TCB)**, and the real engineering work required to close every remaining gap.

## 1. What Exists Today (Verified vs Trusted)

### Verified Today
- **Executable Lean 4 server binary (`Main.lean` + `VerifiedServerCore.lean`):** Compiles with Lean 4 (zero `sorry`, standard axioms only) and runs a live HTTP/1.1 + WAL KV server over a minimal POSIX C shim (`native/tcp_shim.c`).
- **38 Chained Executable Server Modules on `autoprize.org/challenges`** (`8` previously solved `chain-*` foundations + `30` newly published chained modules across 6 layers using multi-file `Dep_*` imports in the Lean 4 judge):
  1. **Layer 1 — Cryptography (14 modules):** `GF(2^8)` field laws, AES MixColumns, AES linear round bijection, AES S-Box bijection, AES-128 key schedule (FIPS 197 A.1), full 10-round AES-128 encrypt/decrypt + FIPS 197 B KAT, `GF(2^128)` GHASH, AES-128-GCM AEAD, FIPS 180-4 SHA-256 + NIST KATs, RFC 2104 HMAC-SHA256 + RFC 5869 HKDF (A.1 KAT), RFC 8439 ChaCha20 quarter-round + stream involution, Poly1305 mod `2^130-5`, ChaCha20-Poly1305 AEAD, RFC 7748 X25519 clamping & `GF(2^255-19)` arithmetic.
  2. **Layer 2 — TLS 1.3 & X.509 PKI (5 modules):** Strict ASN.1 DER TLV codec, X.509 chain validator, RFC 8446 §7.1 TLS 1.3 HKDF-Label key schedule, TLS 1.3 encrypted record layer, TLS 1.3 server handshake FSM.
  3. **Layer 3 — HTTP/1.1 & HTTP/2 (6 modules):** Base64 3-to-4 bijection, streaming byte-chunk HTTP/1.1 header parser, chunked transfer framing + CL/TE smuggling immunity, CRLF-safe response serializer, HTTP/2 9-byte frame header codec + flow-control window safety.
  4. **Layer 4 — Crash-Safe Storage (6 modules):** IEEE 802.3 CRC32 table equivalence, CRC32-framed binary WAL codec, arbitrary byte-truncation WAL crash-recovery prefix theorem, AVL rotations BST preservation, WAL-backed ordered KV index refinement, MVCC snapshot isolation + first-committer-wins.
  5. **Layer 5 — Network, Auth & Sandbox (5 modules):** RFC 9293 TCP FSM + AIMD congestion floor, HMAC-SHA256 signed session tokens + RBAC capability attenuation, epoll connection table & bounded memory quota, CompCert-style While-language DCE optimizer preservation, seL4-style capability confinement & seccomp syscall allowlist.
  6. **Layer 6 — End-to-End Composition (3 modules):** Composed HTTPS pipeline (TLS 1.3 + HTTP/1.1 + Auth), composed durable HTTPS KV server (+ MVCC/WAL), master composed server safety theorem.

### Explicitly Still Trusted Today (Current TCB)
Even once all 38 chained Lean 4 modules above are solved and wired into `VerifiedServerCore.lean`, a Lean 4 binary running on Linux still trusts:
1. **Lean 4 kernel & C runtime** (reference counting / allocator)
2. **C compiler (`gcc`/`clang`)** — unverified compilation from Lean-emitted C to x86-64/ARM machine code
3. **Assembly-level constant-time execution** — source-level proofs do not prevent compiler-introduced timing leaks
4. **POSIX shim (`native/tcp_shim.c`) + Linux kernel (~30M LOC) + glibc + hardware**

## 2. Full End-to-End Roadmap (Closing the Remaining TCB)

To eliminate unverified software all the way down to hardware (reusing proven open-source foundations **seL4 + CompCert + HACL\*/EverCrypt/Jasmin + EverParse** rather than re-proving 700,000+ lines from scratch), the full remaining engineering scope is **~180 interconnected PR-sized modules** (~100,000–250,000 lines of code + proof):

| Layer | Est. Modules | Concrete Deliverables |
| :--- | :---: | :--- |
| **1. NIC Driver + Verified TCP/IP on seL4** | ~40 | virtio-net/NIC driver, Ethernet, ARP, IPv4, checksums, full TCP state machine, retransmission/sliding window, timer wheel, socket IPC |
| **2. Production TLS 1.3 + X.509 (HACL\* / EverParse)** | ~35 | Full RFC 5280 ASN.1 DER + SAN/KeyUsage/BasicConstraints/chain validation, full RFC 8446 server handshake + record layer passing live `curl`/Chrome interop |
| **3. Production HTTP/1.1 + HTTP/2 Server** | ~30 | Streaming incremental parser, chunked encoding, keep-alive/pipelining, full HPACK, HTTP/2 framing/streams/flow control, router, encoder |
| **4. Crash-Safe On-Disk Storage Engine** | ~35 | Block-device IPC, page cache, checksummed WAL, `fsync` barrier crash model, ARIES/redo-undo recovery proof, B-tree page splits/merges, MVCC |
| **5. Auth, Sessions & App Logic** | ~20 | Constant-time token/OAuth verification, CSRF/origin checks, rate limiter, RBAC, XSS/JSON escaping, application handlers |
| **6. seL4 Integration, CompCert Build & Top-Level Refinement** | ~20 | seL4 Microkit/CAmkES protection domains, capability confinement proof, CompCert build pipeline, live `curl`/crash-injection CI, top-level refinement theorem |

*(Building OS kernel + verified compiler + crypto from scratch without seL4/CompCert/HACL\* would require ~850+ modules / 700k–1M+ lines of proof.)*
