-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1667)

import Spec
open Autoprize

theorem tag_inj_c (c1 c2 k1 k2 : Nat) (h1 : k1 ≤ 256) (h2 : k2 ≤ 256)
    (h : c1 * 257 + k1 = c2 * 257 + k2) : c1 = c2 := by
  omega

theorem tag_inj_k (c1 c2 k1 k2 : Nat) (h1 : k1 ≤ 256) (h2 : k2 ≤ 256)
    (h : c1 * 257 + k1 = c2 * 257 + k2) : k1 = k2 := by
  have hc : c1 = c2 := tag_inj_c c1 c2 k1 k2 h1 h2 h
  subst hc
  omega

theorem solution : Statement := by
  intro c1 c2 k1 k2 h1 h2 h
  unfold PQuicInitialSalt6ExportTag at h
  exact ⟨tag_inj_c c1 c2 k1 k2 h1 h2 h, tag_inj_k c1 c2 k1 k2 h1 h2 h⟩
