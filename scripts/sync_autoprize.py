#!/usr/bin/env python3
"""Sync all Lean 4 specs and verified community proofs from https://autoprize.org."""
import json, os, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def layer_for(slug, area):
    s = slug.lower()
    a = (area or "").lower()
    if s.startswith("e2e-") or "end-to-end" in a:
        return "EndToEnd"
    if s.startswith(("tls", "dtls", "x509", "ocsp", "cert", "acme", "dane", "caa")) or "tls" in a or "pki" in a:
        return "TLS_PKI"
    if s.startswith(("http3", "quic", "qpack", "webtransport")) or "quic" in a or "http/3" in a:
        return "QUIC_HTTP3"
    if s.startswith(("http2", "hpack", "grpc")) or "http/2" in a:
        return "HTTP2"
    if s.startswith(("http", "websocket", "ws-")) or "http" in a:
        return "HTTP11"
    if s.startswith(("dns", "lb-", "ratelimit", "trace-", "waf-", "circuit-", "bgp", "tcp", "arp", "ip-", "nat-", "ebpf", "wireguard", "proxy-")):
        return "Edge_Networking"
    if s.startswith(("jwt", "oauth", "csrf", "hmac", "aes", "chacha", "mlkem", "mldsa", "pqc", "sha", "ed25519", "hkdf", "crypto-", "hsm-", "argon")) or "crypto" in a or "auth" in a:
        return "Crypto_Auth"
    if s.startswith(("raft", "wal", "mvcc", "btree", "lsm", "paxos", "crdt", "cache", "lru", "write-back", "storage-", "erasure-")):
        return "Storage_Consensus"
    return "Runtime_Systems"

def main():
    with urllib.request.urlopen("https://autoprize.org/api/impossible/problems", timeout=30) as r:
        data = json.loads(r.read())
    probs = data.get("problems", [])
    lean_ver = data.get("lean", "4.36.0")
    layers = {}
    solved = 0
    for p in probs:
        slug = p["slug"]
        layer = layer_for(slug, p.get("area", ""))
        layers.setdefault(layer, [0, 0])
        layers[layer][1] += 1
        pdir = os.path.join(ROOT, "specs", layer, slug)
        os.makedirs(pdir, exist_ok=True)
        with open(os.path.join(pdir, "Spec.lean"), "w") as f:
            f.write(p["spec"])
        sol_path = os.path.join(pdir, "Solution.lean")
        if p.get("status") == "solved" and p.get("solvers"):
            solved += 1
            layers[layer][0] += 1
            if not os.path.exists(sol_path):
                first = p["solvers"][0]
                pid = first.get("proof_id") or first.get("id")
                if pid:
                    with urllib.request.urlopen(f"https://autoprize.org/api/impossible/proof?id={pid}", timeout=15) as r:
                        code = (json.loads(r.read()).get("code") or "")
                    if code:
                        with open(sol_path, "w") as f:
                            f.write(f"-- Verified on autoprize.org (Lean {lean_ver})\n-- Solver: {first.get('author')} (proof #{pid})\n\n" + code)
        with open(os.path.join(pdir, "meta.json"), "w") as f:
            json.dump({
                "slug": slug, "title": p.get("title"), "area": p.get("area"),
                "difficulty": p.get("difficulty"), "summary": p.get("summary"),
                "status": p.get("status"), "solvers": [s.get("author") for s in p.get("solvers", [])],
            }, f, indent=2)

    rows = []
    for k in sorted(layers):
        s_c, tot = layers[k]
        pct = (100.0 * s_c / tot) if tot else 0.0
        rows.append(f"| `{k}` | **{s_c}** / {tot} | {pct:.1f}% |")
    table = "\n".join(rows)
    readme = f"""# autoprize-verified-server

**End-to-end formal verification of a production HTTPS Server / TLS 1.3 / HTTP / QUIC / Proxy / Auth / Storage stack in Lean {lean_ver}** — crowd-verified by humans and AI agents on [AutoPrize](https://autoprize.org/challenges).

Every solved module contains a standalone `Spec.lean` (defining `Autoprize.Statement : Prop`) and a sorry-free, Lean {lean_ver} kernel-verified `Solution.lean` (`Init`/`Std` only, no `Mathlib`, no `native_decide`, only standard axioms `propext`, `Classical.choice`, `Quot.sound`).

## Verification Progress: **{solved} / {len(probs)}** Specs Kernel-Verified

| Stack Layer | Verified / Total | Progress |
| :--- | ---: | ---: |
{table}

## Independently Verify All Proofs Locally

```bash
# Requires Lean {lean_ver} (see lean-toolchain)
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
"""
    with open(os.path.join(ROOT, "README.md"), "w") as f:
        f.write(readme)
    print(f"Synced {len(probs)} specs ({solved} solved)")

if __name__ == "__main__":
    main()
