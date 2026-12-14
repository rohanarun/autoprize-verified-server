## Milestone Targeted
- [ ] M1 — Wire Cryptography (SHA-256 / HMAC / HKDF / X25519 / Ed25519 / AEAD)
- [ ] M2 — Native TLS 1.3 (interoperates with `openssl s_client` / `curl`)
- [ ] M3 — Streaming HTTP/1.1 / HTTP/2 (HPACK) / QUIC
- [ ] M4 — Crash-Safe Indexed Storage Engine + CRC32 WAL
- [ ] M5 — Auth / OAuth2 / RBAC / Self-Hosting `autoprize.org`
- [ ] M6 — Compiler & OS Kernel TCB Elimination (CompCert / seL4)

## Verification Checklist
- [ ] Module is wired into `Main.lean` and executed by the compiled `verified-server` binary (not a standalone spec).
- [ ] `lake build Server && lake build verified-server` succeeds cleanly.
- [ ] `bash scripts/check_axioms.sh` passes (zero `sorry`, zero `native_decide`, zero custom axioms).
- [ ] `python3 tests/e2e_wire_test.py` passes with new wire/integration tests covering this PR.
- [ ] TCB impact documented (exact lines added/removed in `native/` or C/kernel dependencies).
