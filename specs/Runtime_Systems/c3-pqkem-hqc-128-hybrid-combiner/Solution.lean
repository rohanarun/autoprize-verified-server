-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1724)

import Spec
open Autoprize

theorem combine_eq_unfold (c1 c2 p1 p2 : Nat) :
    PHqc1286Combine c1 p1 = PHqc1286Combine c2 p2 → c1 * 257 + p1 = c2 * 257 + p2 := by
  intro h
  unfold PHqc1286Combine at h
  exact h

theorem combine_fst (c1 c2 p1 p2 : Nat) (h1 : p1 < 257) (h2 : p2 < 257)
    (h : c1 * 257 + p1 = c2 * 257 + p2) : c1 = c2 := by
  omega

theorem combine_snd (c1 c2 p1 p2 : Nat) (h1 : p1 < 257) (h2 : p2 < 257)
    (h : c1 * 257 + p1 = c2 * 257 + p2) : p1 = p2 := by
  omega

theorem solution : Statement := by
  intro c1 c2 p1 p2 h1 h2 h
  have h' := combine_eq_unfold c1 c2 p1 p2 h
  exact ⟨combine_fst c1 c2 p1 p2 h1 h2 h', combine_snd c1 c2 p1 p2 h1 h2 h'⟩
