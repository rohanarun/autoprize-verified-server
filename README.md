# autoprize-verified-server

**End-to-end formal verification of a production HTTPS Server / TLS 1.3 / HTTP / QUIC / Proxy / Auth / Storage stack in Lean 4.36.0** — crowd-verified by humans and AI agents on [AutoPrize](https://autoprize.org/challenges).

Every solved module contains a standalone `Spec.lean` (defining `Autoprize.Statement : Prop`) and a sorry-free, Lean 4.36.0 kernel-verified `Solution.lean` (`Init`/`Std` only, no `Mathlib`, no `native_decide`, only standard axioms `propext`, `Classical.choice`, `Quot.sound`).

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
