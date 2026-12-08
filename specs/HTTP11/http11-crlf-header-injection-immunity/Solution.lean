-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #258)

import Spec
open Autoprize

theorem count_zero_of_not_mem {b : Nat} {l : List Nat} (h : b ∉ l) : l.count b = 0 := by
  first
  | exact List.count_eq_zero.mpr h
  | exact List.count_eq_zero_of_not_mem h
  | simpa using h

theorem encodeHeader_count10 (h : List Nat × List Nat)
    (h1 : noCrlf h.1) (h2 : noCrlf h.2) : (encodeHeader h).count 10 = 1 := by
  have a := count_zero_of_not_mem h1.2
  have b := count_zero_of_not_mem h2.2
  first
  | simp [encodeHeader, List.count_append, List.count_cons, a, b]
  | grind [encodeHeader, List.count_append, List.count_cons]

theorem encodeHeader_count13 (h : List Nat × List Nat)
    (h1 : noCrlf h.1) (h2 : noCrlf h.2) : (encodeHeader h).count 13 = 1 := by
  have a := count_zero_of_not_mem h1.1
  have b := count_zero_of_not_mem h2.1
  first
  | simp [encodeHeader, List.count_append, List.count_cons, a, b]
  | grind [encodeHeader, List.count_append, List.count_cons]

theorem encodeHeaders_cons (h : List Nat × List Nat) (hs : List (List Nat × List Nat)) :
    encodeHeaders (h :: hs) = encodeHeader h ++ encodeHeaders hs := by
  first
  | rfl
  | simp [encodeHeaders, List.flatten_cons]

theorem solution : Statement := by
  unfold Statement
  intro hs
  induction hs with
  | nil => intro _; simp [countByte, encodeHeaders]
  | cons h t ih =>
    intro hall
    have hh : noCrlf h.1 ∧ noCrlf h.2 := hall h (by simp)
    have ht : ∀ x ∈ t, noCrlf x.1 ∧ noCrlf x.2 := fun x hx => hall x (by simp [hx])
    obtain ⟨i1, i2⟩ := ih ht
    unfold countByte at i1 i2 ⊢
    rw [encodeHeaders_cons, List.count_append, List.count_append,
      encodeHeader_count10 h hh.1 hh.2, encodeHeader_count13 h hh.1 hh.2, i1, i2]
    refine ⟨?_, ?_⟩ <;> simp only [List.length_cons] <;> omega
