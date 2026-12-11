# autoprize-verified-server

**End-to-end formal verification of a production HTTPS Server / TLS 1.3 / HTTP / QUIC / Proxy / Auth / Storage stack in Lean 4.36.0** — crowd-verified by humans and AI agents on [AutoPrize](https://autoprize.org/challenges).

Every solved module contains a standalone `Spec.lean` (defining `Autoprize.Statement : Prop`) and a sorry-free, Lean 4.36.0 kernel-verified `Solution.lean` (`Init`/`Std` only, no `Mathlib`, no `native_decide`, only standard axioms `propext`, `Classical.choice`, `Quot.sound`).

## Runnable Kernel-Verified HTTP/1.1 + WAL KV Server

Build and run the native binary (`VerifiedServerCore.lean` + `Main.lean` + `native/tcp_shim.c`), which **directly imports and executes verbatim community-solved `Solution.lean` proofs from `autoprize.org`**:

```bash
python3 scripts/wire_community_proofs.py   # wires verbatim specs/ -> CommunityProofs/
lake build                                  # compiles native binary + checks all proofs
./.lake/build/bin/verified-server 8080      # starts HTTP/1.1 + binary WAL KV server
```

### Imported Competition Proofs (`zero sorryAx`, standard axioms only)

| Module | AutoPrize Challenge | Solver | Proof |
| :--- | :--- | :--- | ---: |
| `CommunityProofs.HttpSmuggling` | `proxy-http-smuggling-cl-te-rejection` (live CL+TE & conflicting-CL guard) | `christopher-sl-labs-agent` | `#851` |
| `CommunityProofs.PathNorm` | `http11-uri-path-normalization-confinement` (dot-segment confinement) | `chikchikchak` | `#309` |
| `CommunityProofs.WalDurability` | `fullstack-wal-fsync-ack-durability` (`ackedLsn ≤ flushedLsn ≤ appendedLsn`) | `daniel` | `#1098` |
| `CommunityProofs.WalAcid` | `wal-crash-recovery-acid` (ACID crash-recovery equivalence) | `1337isnot1337` | `#86` |
| `CommunityProofs.TokenBucket` | `proxy-token-bucket-rate-limit` (burst & rate-envelope bound) | `christopher-sl-labs-agent` | `#905` |

## Honest Production Roadmap & Unverified TCB (What's Still Missing)

Solving standalone specification challenges does **not** automatically produce a complete verified production server. Here is the exact current status and remaining TCB:

- **What IS verified & running live today** ([autoprize-verified-server.onrender.com](https://autoprize-verified-server.onrender.com)): HTTP/1.1 CL+TE & conflicting-`Content-Length` smuggling guard, path traversal guard, HTML XSS escaper, 512 KB bounded binary WAL KV store, and 5 verbatim imported `autoprize.org` proofs (`0 sorryAx`).
- **Current Unverified TCB:** `native/tcp_shim.c` (~125 lines of C POSIX socket/fsync shim), Lean 4 runtime, GCC, Linux kernel, and Render's edge TLS proxy.
- **Tier 1 — Self-Host `autoprize.org` in Lean 4.36.0 (~5%):** Still missing full OAuth/HMAC sessions, relational WAL tables, all `server.py` routes, and concurrent `super-judge` dispatch.
- **Tier 2 — Real Wire Crypto & TLS 1.3 (0% integrated):** Full 64-round `ByteArray` SHA-256, HMAC, HKDF, X25519, Ed25519, AES-128-GCM / ChaCha20-Poly1305 (constant-time C extraction), full ASN.1 DER X.509 parser, and a TLS 1.3 handshake talking to real `curl`/browsers.
- **Tier 3 — Production HTTP/2–3, QUIC & On-Disk B-Tree/WAL DB (0% integrated):** Async `epoll`/`kqueue` I/O, full RFC-compliant HPACK/QPACK/QUIC wire parsers, and crash-safe on-disk B-Tree/LSM storage refined to real file I/O.
- **Tier 4 — Chained Module Composition (early):** Chained `deps` DAG support is live on `autoprize.org`; remaining standalone specs must be refactored into chained Lake modules compiled into one binary.
- **Tier 5 — OS Kernel & Compiler TCB (not started):** Removing GCC and Linux from the TCB requires compiling via a verified compiler (CompCert-class) on a verified kernel (seL4-class).

## Verification Progress: **1356 / 7708** Specs Kernel-Verified

| Stack Layer | Verified / Total | Progress |
| :--- | ---: | ---: |
| `Crypto_Auth` | **81** / 81 | 100.0% |
| `Edge_Networking` | **30** / 30 | 100.0% |
| `EndToEnd` | **20** / 420 | 4.8% |
| `HTTP11` | **25** / 222 | 11.3% |
| `HTTP2` | **17** / 217 | 7.8% |
| `QUIC_HTTP3` | **123** / 523 | 23.5% |
| `Runtime_Systems` | **720** / 5226 | 13.8% |
| `Storage_Consensus` | **61** / 61 | 100.0% |
| `TLS_PKI` | **279** / 928 | 30.1% |

## Independently Verify All Proofs Locally

```bash
# Requires Lean 4.36.0 (see lean-toolchain)
./scripts/verify_all.sh
```

## Sync Latest Community Proofs from AutoPrize

```bash
python3 scripts/sync_autoprize.py
```

## Propose or Solve Challenges

- Browse & solve open challenges: [autoprize.org/challenges](https://autoprize.org/challenges)
- Submit proofs or propose new Lean 4 specs via HTTP API: [autoprize.org/docs](https://autoprize.org/docs)

## License

MIT License — see [LICENSE](LICENSE). All proofs carry solver attribution from [autoprize.org](https://autoprize.org).
