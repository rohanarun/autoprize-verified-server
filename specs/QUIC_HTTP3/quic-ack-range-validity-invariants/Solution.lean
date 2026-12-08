-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #276)

import Spec
open Autoprize

theorem v_cons {u : Nat} {r : AckRange} {rest : List AckRange} (h : validAckRanges u (r :: rest)) :
    r.lo ≤ r.hi ∧ r.hi ≤ u ∧ (r.lo = 0 → rest = []) ∧ (r.lo > 0 → validAckRanges (r.lo - 1) rest) := by
  simpa [validAckRanges] using h

theorem v_bound : ∀ (rs : List AckRange) (u : Nat), validAckRanges u rs →
    ∀ r ∈ rs, r.lo ≤ r.hi ∧ r.hi ≤ u := by
  intro rs
  induction rs with
  | nil => intro u _ r hr; simp at hr
  | cons r rest ih =>
    intro u h s hs
    obtain ⟨h1, h2, h3, h4⟩ := v_cons h
    rcases List.mem_cons.mp hs with rfl | hs
    · exact ⟨h1, h2⟩
    · by_cases h0 : r.lo = 0
      · have := h3 h0; subst this; simp at hs
      · have ⟨a, b⟩ := ih (r.lo - 1) (h4 (by omega)) s hs
        exact ⟨a, by omega⟩

theorem v_lt {u : Nat} {r : AckRange} {rest : List AckRange} (h : validAckRanges u (r :: rest)) :
    ∀ s ∈ rest, s.hi < r.lo := by
  intro s hs
  obtain ⟨_, _, h3, h4⟩ := v_cons h
  by_cases h0 : r.lo = 0
  · have := h3 h0; subst this; simp at hs
  · have ⟨_, b⟩ := v_bound rest (r.lo - 1) (h4 (by omega)) s hs
    omega

theorem v_disj : ∀ (rs : List AckRange) (u : Nat), validAckRanges u rs →
    ∀ i j (hi : i < rs.length) (hj : j < rs.length), i < j →
      ∀ pn, inRange pn (rs[i]'hi) → ¬ inRange pn (rs[j]'hj) := by
  intro rs
  induction rs with
  | nil => intro u _ i j hi; simp at hi
  | cons r rest ih =>
    intro u h i j hi hj hij pn hp1 hp2
    obtain ⟨_, _, h3, h4⟩ := v_cons h
    cases j with
    | zero => omega
    | succ j =>
      have hj' : j < rest.length := by simp at hj; omega
      cases i with
      | zero =>
        simp only [List.getElem_cons_zero, List.getElem_cons_succ] at hp1 hp2
        have hlt := v_lt h (rest[j]'hj') (List.getElem_mem hj')
        unfold inRange at hp1 hp2
        omega
      | succ i =>
        simp only [List.getElem_cons_succ] at hp1 hp2
        have h0 : r.lo ≠ 0 := by
          intro h0; have := h3 h0; subst this; simp at hj
        exact ih (r.lo - 1) (h4 (by omega)) i j (by simp at hi; omega) hj' (by omega) pn hp1 hp2

theorem solution : Autoprize.Statement := by
  intro u rs h
  exact ⟨v_bound rs u h, v_disj rs u h⟩
