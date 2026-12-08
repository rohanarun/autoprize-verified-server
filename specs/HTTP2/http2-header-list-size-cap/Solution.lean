-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #385)

import Spec
open Autoprize

theorem headerListBytes_nil : headerListBytes [] = 0 := by
  simp [headerListBytes]

theorem headerListBytes_cons (f : Nat × Nat) (rest : List (Nat × Nat)) :
    headerListBytes (f :: rest) = fieldBytes f + headerListBytes rest := by
  simp [headerListBytes]

theorem aux_eq (maxSize : Nat) (hs : List (Nat × Nat)) :
    ∀ acc : Nat, decodeBoundedAux maxSize acc hs =
      if acc + headerListBytes hs ≤ maxSize then some (acc + headerListBytes hs) else none := by
  induction hs with
  | nil => intro acc; simp [decodeBoundedAux, headerListBytes_nil]
  | cons f rest ih =>
    intro acc
    rw [headerListBytes_cons]
    simp only [decodeBoundedAux]
    rw [ih]
    by_cases h1 : acc + fieldBytes f ≤ maxSize
    · rw [if_pos h1]
      have e : acc + fieldBytes f + headerListBytes rest = acc + (fieldBytes f + headerListBytes rest) := by omega
      rw [e]
    · rw [if_neg h1]
      have h2 : ¬ (acc + (fieldBytes f + headerListBytes rest) ≤ maxSize) := by omega
      rw [if_neg h2]

theorem decode_eq (maxSize : Nat) (hs : List (Nat × Nat)) :
    decodeHeadersBounded maxSize hs =
      if headerListBytes hs ≤ maxSize then some (headerListBytes hs) else none := by
  unfold decodeHeadersBounded
  rw [aux_eq]
  simp

theorem solution : Statement := by
  intro maxSize hs
  rw [decode_eq]
  by_cases h : headerListBytes hs ≤ maxSize
  · rw [if_pos h]
    constructor
    · exact ⟨fun _ => h, fun _ => rfl⟩
    · constructor
      · intro hc; cases hc
      · intro hc; omega
  · rw [if_neg h]
    constructor
    · constructor
      · intro hc; cases hc
      · intro hc; exact absurd hc h
    · constructor
      · intro _; omega
      · intro _; rfl
