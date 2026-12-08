-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #106)

import Spec
open Autoprize

theorem cons_sorted (a b : Nat) (l : Ring) (hl : sortedRing l)
    (hh : ∀ h : Nat × Nat, List.head? l = some h → a < h.1) : sortedRing ((a, b) :: l) := by
  match l, hl, hh with
  | [], _, _ => simp [sortedRing]
  | (c, d) :: r, hl, hh =>
    simp only [sortedRing]
    exact ⟨hh (c, d) rfl, hl⟩

theorem sorted_tail (a b : Nat) (l : Ring) (h : sortedRing ((a, b) :: l)) : sortedRing l := by
  match l, h with
  | [], _ => simp [sortedRing]
  | (c, d) :: r, h =>
    simp only [sortedRing] at h
    exact h.2

theorem sorted_head (a b : Nat) (l : Ring) (h : sortedRing ((a, b) :: l)) :
    ∀ x : Nat × Nat, List.head? l = some x → a < x.1 := by
  match l, h with
  | [], _ =>
    intro x hx
    simp at hx
  | (c, d) :: r, h =>
    intro x hx
    simp only [sortedRing] at h
    simp only [List.head?_cons, Option.some.injEq] at hx
    subst hx
    exact h.1

theorem head_insert (p nid : Nat) (l : Ring) (x : Nat × Nat)
    (hx : List.head? (insertNode p nid l) = some x) : x = (p, nid) ∨ List.head? l = some x := by
  match l, hx with
  | [], hx =>
    simp only [insertNode, List.head?_cons, Option.some.injEq] at hx
    exact Or.inl hx.symm
  | (hp, hid) :: rest, hx =>
    simp only [insertNode] at hx
    by_cases h1 : p < hp
    · rw [if_pos h1] at hx
      simp only [List.head?_cons, Option.some.injEq] at hx
      exact Or.inl hx.symm
    · rw [if_neg h1] at hx
      by_cases h2 : hp < p
      · rw [if_pos h2] at hx
        exact Or.inr hx
      · rw [if_neg h2] at hx
        exact Or.inr hx

theorem insert_sorted (p nid : Nat) : ∀ ring : Ring, sortedRing ring → sortedRing (insertNode p nid ring)
  | [], _ => by simp [insertNode, sortedRing]
  | (hp, hid) :: rest, h => by
    simp only [insertNode]
    by_cases h1 : p < hp
    · rw [if_pos h1]
      simp only [sortedRing]
      exact ⟨h1, h⟩
    · rw [if_neg h1]
      by_cases h2 : hp < p
      · rw [if_pos h2]
        apply cons_sorted _ _ _ (insert_sorted p nid rest (sorted_tail _ _ _ h))
        intro x hx
        rcases head_insert p nid rest x hx with rfl | hx'
        · exact h2
        · exact sorted_head _ _ _ h x hx'
      · rw [if_neg h2]
        exact h

theorem findGE_mem (k : Nat) : ∀ (ring : Ring) (nid : Nat), findGE k ring = some nid → ∃ p, (p, nid) ∈ ring
  | [], nid, h => by simp [findGE] at h
  | (q, i) :: rest, nid, h => by
    simp only [findGE] at h
    by_cases hk : k ≤ q
    · rw [if_pos hk] at h
      cases Option.some.inj h
      exact ⟨q, by simp⟩
    · rw [if_neg hk] at h
      obtain ⟨p, hp⟩ := findGE_mem k rest nid h
      exact ⟨p, List.mem_cons.mpr (Or.inr hp)⟩

theorem findGE_insert (k p nid : Nat) : ∀ ring : Ring,
    findGE k (insertNode p nid ring) = some nid ∨ findGE k (insertNode p nid ring) = findGE k ring
  | [] => by
    by_cases hk : k ≤ p
    · left
      simp [insertNode, findGE, hk]
    · right
      simp [insertNode, findGE, hk]
  | (hp, hid) :: rest => by
    by_cases h1 : p < hp
    · by_cases hk : k ≤ p
      · left
        simp [insertNode, findGE, h1, hk]
      · right
        simp [insertNode, findGE, h1, hk]
    · by_cases h2 : hp < p
      · have e : insertNode p nid ((hp, hid) :: rest) = (hp, hid) :: insertNode p nid rest := by
          simp only [insertNode]
          rw [if_neg h1, if_pos h2]
        rw [e]
        by_cases hk : k ≤ hp
        · right
          simp only [findGE]
          rw [if_pos hk, if_pos hk]
        · have ih := findGE_insert k p nid rest
          simp only [findGE, if_neg hk]
          exact ih
      · right
        have e : insertNode p nid ((hp, hid) :: rest) = (hp, hid) :: rest := by
          simp only [insertNode]
          rw [if_neg h1, if_neg h2]
        rw [e]

theorem part2 : ∀ (ring : Ring) (k : Nat), ring ≠ [] → ∃ p nid, (p, nid) ∈ ring ∧ route ring k = some nid := by
  intro ring k hne
  cases ring with
  | nil => exact absurd rfl hne
  | cons hd rest =>
    obtain ⟨q, i⟩ := hd
    cases hf : findGE k ((q, i) :: rest) with
    | none => exact ⟨q, i, by simp, by simp [route, hf]⟩
    | some n =>
      obtain ⟨p, hp⟩ := findGE_mem k _ n hf
      exact ⟨p, n, hp, by simp [route, hf]⟩

theorem part3 : ∀ (ring : Ring) (p newId k : Nat),
    sortedRing ring → ring ≠ [] → (∀ q id, (q, id) ∈ ring → q ≠ p ∧ id ≠ newId) →
    route (insertNode p newId ring) k = some newId ∨
    route (insertNode p newId ring) k = route ring k := by
  intro ring p newId k hs hne hfresh
  cases ring with
  | nil => exact absurd rfl hne
  | cons hd rest =>
    obtain ⟨hp, hid⟩ := hd
    have hfi := findGE_insert k p newId ((hp, hid) :: rest)
    by_cases h1 : p < hp
    · have e : insertNode p newId ((hp, hid) :: rest) = (p, newId) :: (hp, hid) :: rest := by
        simp only [insertNode]
        rw [if_pos h1]
      rw [e] at hfi ⊢
      rcases hfi with h | h
      · left
        simp [route, h]
      · cases hf : findGE k ((hp, hid) :: rest) with
        | none =>
          left
          simp [route, h, hf]
        | some n =>
          right
          simp [route, h, hf]
    · by_cases h2 : hp < p
      · have e : insertNode p newId ((hp, hid) :: rest) = (hp, hid) :: insertNode p newId rest := by
          simp only [insertNode]
          rw [if_neg h1, if_pos h2]
        rw [e] at hfi ⊢
        rcases hfi with h | h
        · left
          simp [route, h]
        · right
          simp [route, h]
      · have e : insertNode p newId ((hp, hid) :: rest) = (hp, hid) :: rest := by
          simp only [insertNode]
          rw [if_neg h1, if_neg h2]
        rw [e]
        right
        rfl

theorem solution : Statement :=
  ⟨fun ring p nid h => insert_sorted p nid ring h, part2, part3⟩
