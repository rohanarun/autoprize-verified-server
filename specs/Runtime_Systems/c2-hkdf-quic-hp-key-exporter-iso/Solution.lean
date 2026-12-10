-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1768)

import Spec
open Autoprize

theorem solution : Statement := by
  intro c1 c2 k1 k2 h1 h2 h
  unfold PQuicHpKey6ExportTag at h
  constructor <;> omega
