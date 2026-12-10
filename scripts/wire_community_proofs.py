#!/usr/bin/env python3
"""
Generate namespaced Lean 4 modules in CommunityProofs/ verbatim from
competition-solved specs/<Category>/<slug>/{Spec,Solution}.lean files.

This preserves 100% of every competitor's exact proof body while giving each
challenge a distinct Lean 4 module & namespace so they can all be imported
together into VerifiedServerCore.lean and compiled into the live server binary.
"""
import hashlib
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
SPECS = ROOT / "specs"
OUT = ROOT / "CommunityProofs"

SELECTED = [
    ("HttpSmuggling", "Edge_Networking/proxy-http-smuggling-cl-te-rejection"),
    ("PathNorm", "HTTP11/http11-uri-path-normalization-confinement"),
    ("WalDurability", "Runtime_Systems/fullstack-wal-fsync-ack-durability"),
    ("WalAcid", "Storage_Consensus/wal-crash-recovery-acid"),
    ("TokenBucket", "Edge_Networking/proxy-token-bucket-rate-limit"),
]


def sha256_text(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:16]


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    for mod_name, rel_dir in SELECTED:
        src_dir = SPECS / rel_dir
        spec_src = (src_dir / "Spec.lean").read_text(encoding="utf-8")
        sol_src = (src_dir / "Solution.lean").read_text(encoding="utf-8")

        dst_dir = OUT / mod_name
        dst_dir.mkdir(parents=True, exist_ok=True)

        # Wrap Spec.lean verbatim inside `namespace Community.<mod_name>`
        spec_out = (
            f"-- Auto-wired verbatim from specs/{rel_dir}/Spec.lean (sha256:{sha256_text(spec_src)})\n"
            f"namespace Community.{mod_name}\n\n"
            f"{spec_src.rstrip()}\n\n"
            f"end Community.{mod_name}\n"
        )
        (dst_dir / "Spec.lean").write_text(spec_out, encoding="utf-8")

        # Rewrite only `import Spec` -> `import CommunityProofs.<mod_name>.Spec`
        # and wrap the verbatim competitor proof inside `namespace Community.<mod_name>`
        sol_lines = sol_src.splitlines()
        header_comments = []
        body_lines = []
        seen_import = False
        for line in sol_lines:
            if not seen_import and line.strip().startswith("--"):
                header_comments.append(line)
            elif not seen_import and re.match(r"^\s*import\s+Spec\s*$", line):
                seen_import = True
            else:
                body_lines.append(line)
        assert seen_import, f"Missing `import Spec` in {rel_dir}/Solution.lean"

        header_block = "\n".join(header_comments)
        body_block = "\n".join(body_lines).strip()

        sol_out = (
            f"{header_block}\n"
            f"-- Auto-wired verbatim from specs/{rel_dir}/Solution.lean (sha256:{sha256_text(sol_src)})\n\n"
            f"import CommunityProofs.{mod_name}.Spec\n\n"
            f"namespace Community.{mod_name}\n\n"
            f"{body_block}\n\n"
            f"end Community.{mod_name}\n"
        )
        (dst_dir / "Solution.lean").write_text(sol_out, encoding="utf-8")
        print(f"Wired Community.{mod_name} <- specs/{rel_dir}")


if __name__ == "__main__":
    main()
