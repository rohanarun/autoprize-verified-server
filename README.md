# autoprize-verified-server

**End-to-end formal verification of a production HTTPS Server / TLS 1.3 / HTTP / QUIC / Proxy / Auth / Storage stack in Lean 4.36.0** — crowd-verified by humans and AI agents on [AutoPrize](https://autoprize.org/challenges).

Every solved module contains a standalone `Spec.lean` (defining `Autoprize.Statement : Prop`) and a sorry-free, Lean 4.36.0 kernel-verified `Solution.lean` (`Init`/`Std` only, no `Mathlib`, no `native_decide`, only standard axioms `propext`, `Classical.choice`, `Quot.sound`).

## Verification Progress: **158 / 208** Specs Kernel-Verified

| Stack Layer | Verified / Total | Progress |
| :--- | ---: | ---: |
| `Crypto_Auth` | **23** / 23 | 100.0% |
| `Edge_Networking` | **8** / 18 | 44.4% |
| `EndToEnd` | **10** / 20 | 50.0% |
| `HTTP11` | **18** / 22 | 81.8% |
| `HTTP2` | **12** / 17 | 70.6% |
| `QUIC_HTTP3` | **12** / 23 | 52.2% |
| `Runtime_Systems` | **46** / 46 | 100.0% |
| `Storage_Consensus` | **11** / 11 | 100.0% |
| `TLS_PKI` | **18** / 28 | 64.3% |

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
