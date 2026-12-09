-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #630)

import Spec
open Autoprize

theorem pskLast_aux : ∀ (exts : List Nat) (i : Nat),
    pskIsLastValid exts = true →
    exts[i]? = some pskExtType →
    i + 1 = exts.length
  | [], i, _, h => by simp at h
  | [x], i, _, h => by
      cases i with
      | zero => rfl
      | succ j => simp at h
  | x :: y :: rest, i, hv, h => by
      simp only [pskIsLastValid, Bool.and_eq_true, bne_iff_ne, ne_eq] at hv
      cases i with
      | zero =>
          simp at h
          exact absurd h hv.1
      | succ j =>
          have ih := pskLast_aux (y :: rest) j hv.2 (by simpa using h)
          simp only [List.length_cons] at ih ⊢
          omega

theorem solution : Statement := pskLast_aux
