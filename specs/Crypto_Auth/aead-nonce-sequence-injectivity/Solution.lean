-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #629)

import Spec
open Autoprize

theorem aeadXorInj : ∀ iv s1 s2 : List Bool,
    s1.length = iv.length → s2.length = iv.length →
    xorBits iv s1 = xorBits iv s2 → s1 = s2
  | [], [], [], _, _, _ => rfl
  | [], _ :: _, _, h, _, _ => by simp at h
  | [], [], _ :: _, _, h, _ => by simp at h
  | _ :: _, [], _, h, _, _ => by simp at h
  | _ :: _, _ :: _, [], _, h, _ => by simp at h
  | a :: as, b :: bs, c :: cs, h1, h2, h3 => by
    simp only [xorBits, List.cons.injEq] at h3
    have hbc : b = c := by
      have := h3.1
      cases a <;> cases b <;> cases c <;> simp_all
    subst hbc
    simp only [List.length_cons, Nat.add_right_cancel_iff] at h1 h2
    rw [aeadXorInj as bs cs h1 h2 h3.2]

theorem solution : Statement := aeadXorInj
