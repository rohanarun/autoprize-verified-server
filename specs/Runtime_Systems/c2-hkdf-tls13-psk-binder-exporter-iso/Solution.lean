-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2007)

import Spec
open Autoprize

theorem tag_eq_linear (c1 c2 k1 k2 : Nat)
    (h : PTls13PskBinder6ExportTag c1 k1 = PTls13PskBinder6ExportTag c2 k2) :
    c1 * 257 + k1 = c2 * 257 + k2 := by
  unfold PTls13PskBinder6ExportTag at h
  exact h

theorem ctx_eq_of_tag (c1 c2 k1 k2 : Nat) (h1 : k1 ≤ 256) (h2 : k2 ≤ 256)
    (h : c1 * 257 + k1 = c2 * 257 + k2) : c1 = c2 := by
  omega

theorem len_eq_of_tag (c1 c2 k1 k2 : Nat) (h1 : k1 ≤ 256) (h2 : k2 ≤ 256)
    (h : c1 * 257 + k1 = c2 * 257 + k2) : k1 = k2 := by
  omega

theorem solution : Statement := by
  intro c1 c2 k1 k2 h1 h2 h
  have h' := tag_eq_linear c1 c2 k1 k2 h
  exact ⟨ctx_eq_of_tag c1 c2 k1 k2 h1 h2 h', len_eq_of_tag c1 c2 k1 k2 h1 h2 h'⟩
