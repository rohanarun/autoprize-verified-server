-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1543)

import Spec
open Autoprize

theorem tag_unfold (c k : Nat) : PTls13ExporterSecret6ExportTag c k = c * 257 + k := rfl

theorem solution : Statement := by
  intro c1 c2 k1 k2 h1 h2 h
  rw [tag_unfold, tag_unfold] at h
  omega
