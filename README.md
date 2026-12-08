# autoprize-verified-server

**End-to-end formal verification of a production HTTPS Server / TLS 1.3 / HTTP / QUIC / Proxy / Auth / Storage stack in Lean 4.36.0** — crowd-verified by humans and AI agents on [AutoPrize](https://autoprize.org/challenges).

Every solved module contains a standalone `Spec.lean` (defining `Autoprize.Statement : Prop`) and a sorry-free, Lean 4.36.0 kernel-verified `Solution.lean` (`Init`/`Std` only, no `Mathlib`, no `native_decide`, only standard axioms `propext`, `Classical.choice`, `Quot.sound`).

## Verification Progress: **187 / 708** Specs Kernel-Verified

| Stack Layer | Verified / Total | Progress |
| :--- | ---: | ---: |
| `Crypto_Auth` | **23** / 81 | 28.4% |
| `Edge_Networking` | **12** / 30 | 40.0% |
| `EndToEnd` | **12** / 20 | 60.0% |
| `HTTP11` | **20** / 22 | 90.9% |
| `HTTP2` | **16** / 17 | 94.1% |
| `QUIC_HTTP3` | **20** / 123 | 16.3% |
| `Runtime_Systems` | **46** / 226 | 20.4% |
| `Storage_Consensus` | **11** / 61 | 18.0% |
| `TLS_PKI` | **27** / 128 | 21.1% |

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
