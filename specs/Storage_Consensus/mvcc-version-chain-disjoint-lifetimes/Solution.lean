-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #457)

import Spec
open Autoprize

theorem valid_tail (v w : TupleVer) (rest : List TupleVer)
    (h : ValidChain (v :: w :: rest)) : ValidChain (w :: rest) := by
  simp only [ValidChain] at h
  exact h.2.2

theorem valid_mono (rest : List TupleVer) :
    ∀ (v : TupleVer), ValidChain (v :: rest) →
    ∀ (k : Nat) (hk : k < rest.length), v.xmin ≤ (rest[k]'hk).xmin := by
  induction rest with
  | nil => intro v _ k hk; simp at hk
  | cons w rest ih =>
    intro v h k hk
    have h' := h
    simp only [ValidChain] at h'
    have h1 : v.xmin ≤ w.xmin := h'.2.1
    have h2 : ValidChain (w :: rest) := h'.2.2
    cases k with
    | zero => simpa using h1
    | succ k =>
      have hk' : k < rest.length := by
        simp only [List.length_cons] at hk
        omega
      have := ih w h2 k hk'
      simp only [List.getElem_cons_succ]
      exact Nat.le_trans h1 this

theorem head_visible_excl (v w : TupleVer) (rest : List TupleVer) (snap : Nat)
    (h : ValidChain (v :: w :: rest)) (hv : verVisible snap v) :
    ∀ (k : Nat) (hk : k < (w :: rest).length),
      ¬ verVisible snap ((w :: rest)[k]'hk) := by
  intro k hk hvis
  have h' := h
  simp only [ValidChain] at h'
  have hx : v.xmax = some w.xmin := h'.1
  have h2 : ValidChain (w :: rest) := h'.2.2
  have hlt : snap < w.xmin := by
    have hv2 := hv.2
    rw [hx] at hv2
    exact hv2
  have hm : w.xmin ≤ ((w :: rest)[k]'hk).xmin := by
    cases k with
    | zero => simp
    | succ k =>
      have hk' : k < rest.length := by
        simp only [List.length_cons] at hk
        omega
      simp only [List.getElem_cons_succ]
      exact valid_mono rest w h2 k hk'
  exact Nat.lt_irrefl snap (Nat.lt_of_lt_of_le hlt (Nat.le_trans hm hvis.1))

theorem main (chain : List TupleVer) :
    ∀ (snap i j : Nat) (hi : i < chain.length) (hj : j < chain.length),
    ValidChain chain →
    verVisible snap (chain[i]'hi) →
    verVisible snap (chain[j]'hj) →
    i = j := by
  induction chain with
  | nil => intro snap i j hi; simp at hi
  | cons v rest ih =>
    intro snap i j hi hj hc hvi hvj
    cases rest with
    | nil =>
      simp only [List.length_cons, List.length_nil] at hi hj
      omega
    | cons w rest =>
      cases i with
      | zero =>
        cases j with
        | zero => rfl
        | succ j =>
          simp only [List.getElem_cons_succ] at hvj
          exact absurd hvj (head_visible_excl v w rest snap hc hvi j _)
      | succ i =>
        cases j with
        | zero =>
          simp only [List.getElem_cons_succ] at hvi
          exact absurd hvi (head_visible_excl v w rest snap hc hvj i _)
        | succ j =>
          simp only [List.getElem_cons_succ] at hvi hvj
          have hi' : i < (w :: rest).length := by
            simp only [List.length_cons] at hi ⊢
            omega
          have hj' : j < (w :: rest).length := by
            simp only [List.length_cons] at hj ⊢
            omega
          have := ih snap i j hi' hj' (valid_tail v w rest hc) hvi hvj
          omega

theorem solution : Statement := by
  intro chain snap i j hi hj hc hvi hvj
  exact main chain snap i j hi hj hc hvi hvj
