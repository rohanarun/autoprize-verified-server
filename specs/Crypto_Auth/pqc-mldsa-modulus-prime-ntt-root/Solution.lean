-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #557)

import Spec
open Autoprize

theorem q_form : qMldsa = 2 ^ 23 - 2 ^ 13 + 1 := by
  decide +kernel

theorem q_sub_one_div : (qMldsa - 1) % 512 = 0 := by
  decide +kernel

theorem pow256 : modPowFast 1753 256 qMldsa = qMldsa - 1 := by
  decide +kernel

theorem pow512 : modPowFast 1753 512 qMldsa = 1 := by
  decide +kernel

theorem solution : Statement :=
  ⟨q_form, q_sub_one_div, pow256, pow512⟩
