-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1810)

import Spec
open Autoprize

theorem tag_eq_linear (c1 c2 k1 k2 : Nat)
    (h : PTls13ServerAts6ExportTag c1 k1 = PTls13ServerAts6ExportTag c2 k2) :
    c1 * 385 + k1 = c2 * 385 + k2 := by
  unfold PTls13ServerAts6ExportTag at h
  exact h

theorem ctx_eq (c1 c2 k1 k2 : Nat) (h1 : k1 ≤ 384) (h2 : k2 ≤ 384)
    (h : c1 * 385 + k1 = c2 * 385 + k2) : c1 = c2 := by
  omega

theorem len_eq (c1 c2 k1 k2 : Nat) (h1 : k1 ≤ 384) (h2 : k2 ≤ 384)
    (h : c1 * 385 + k1 = c2 * 385 + k2) : k1 = k2 := by
  omega

theorem solution : Statement := by
  intro c1 c2 k1 k2 h1 h2 h
  have h' := tag_eq_linear c1 c2 k1 k2 h
  exact ⟨ctx_eq c1 c2 k1 k2 h1 h2 h', len_eq c1 c2 k1 k2 h1 h2 h'⟩
