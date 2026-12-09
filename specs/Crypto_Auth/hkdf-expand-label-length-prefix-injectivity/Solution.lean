-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #572)

import Spec
open Autoprize

theorem len_prefix_inj (a b r s : List Nat)
    (h : a.length :: (a ++ r) = b.length :: (b ++ s)) : a = b ∧ r = s := by
  simp only [List.cons.injEq] at h
  obtain ⟨hl, h⟩ := h
  exact List.append_inj h hl

theorem len_list_inj (a b : List Nat)
    (h : a.length :: a = b.length :: b) : a = b := by
  simp only [List.cons.injEq] at h
  exact h.2

theorem encode_eq (o : Nat) (l c : List Nat) :
    encodeHkdfLabel ⟨o, l, c⟩ = o :: l.length :: (l ++ (c.length :: c)) := by
  simp [encodeHkdfLabel]

theorem solution : Statement := by
  intro h1 h2 h
  cases h1 with
  | mk o1 l1 c1 =>
  cases h2 with
  | mk o2 l2 c2 =>
  rw [encode_eq, encode_eq] at h
  simp only [List.cons.injEq] at h
  obtain ⟨ho, hl, hrest⟩ := h
  obtain ⟨hl', hc⟩ := List.append_inj hrest hl
  have hc' := len_list_inj c1 c2 hc
  subst ho
  subst hl'
  subst hc'
  rfl
