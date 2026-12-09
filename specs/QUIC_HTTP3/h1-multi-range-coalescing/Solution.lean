-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1130)

import Spec
open Autoprize

def headLoGe (a : Nat) : List Interval → Prop
  | [] => True
  | b :: _ => a ≤ b.lo

theorem vs_cons (a : Interval) (r : List Interval) (h : validSorted (a :: r)) :
    a.lo ≤ a.hi ∧ headLoGe a.lo r ∧ validSorted r := by
  cases r with
  | nil => simp only [validSorted] at h; exact ⟨h, trivial, trivial⟩
  | cons b r' => simp only [validSorted] at h; exact ⟨h.1, h.2.1, h.2.2⟩

theorem hl_mono (a a' : Nat) (r : List Interval) (h : a ≤ a') (h' : headLoGe a' r) : headLoGe a r := by
  cases r with
  | nil => trivial
  | cons b r' => simp only [headLoGe] at h' ⊢; omega

theorem max_facts (a b : Nat) : a ≤ Nat.max a b ∧ b ≤ Nat.max a b ∧ (Nat.max a b = a ∨ Nat.max a b = b) := by
  first
  | (unfold Nat.max; split <;> omega)
  | (simp only [Nat.max_def]; split <;> omega)
  | exact ⟨Nat.le_max_left a b, Nat.le_max_right a b, by omega⟩

theorem union (x : Nat) (a b : Interval) (h1 : a.lo ≤ b.lo) (h2 : b.lo ≤ a.hi + 1) :
    inInterval x { lo := a.lo, hi := Nat.max a.hi b.hi } ↔ inInterval x a ∨ inInterval x b := by
  have := max_facts a.hi b.hi
  unfold inInterval
  dsimp only
  constructor <;> intro h <;> omega

theorem L (x : Nat) : ∀ (rest : List Interval) (cur : Interval), cur.lo ≤ cur.hi →
    headLoGe cur.lo rest → validSorted rest →
    (inAny x (coalesceAux cur rest) ↔ inInterval x cur ∨ inAny x rest) := by
  intro rest
  induction rest with
  | nil => intro cur _ _ _; simp [coalesceAux, inAny]
  | cons nxt rest ih =>
    intro cur hc hh hv
    simp only [headLoGe] at hh
    obtain ⟨hn1, hn2, hn3⟩ := vs_cons nxt rest hv
    simp only [coalesceAux]
    split
    · rename_i hm
      have mf := max_facts cur.hi nxt.hi
      rw [ih { lo := cur.lo, hi := Nat.max cur.hi nxt.hi } (by dsimp only; omega)
            (hl_mono _ _ _ hh hn2) hn3, union x cur nxt hh hm]
      simp only [inAny]
      constructor
      · intro h; rcases h with (h | h) | h
        · exact Or.inl h
        · exact Or.inr (Or.inl h)
        · exact Or.inr (Or.inr h)
      · intro h; rcases h with h | h | h
        · exact Or.inl (Or.inl h)
        · exact Or.inl (Or.inr h)
        · exact Or.inr h
    · simp only [inAny]
      rw [ih nxt hn1 hn2 hn3]

theorem solution : Autoprize.Statement := by
  intro rs x hv
  cases rs with
  | nil => simp [coalesceSorted, inAny]
  | cons a rest =>
    obtain ⟨h1, h2, h3⟩ := vs_cons a rest hv
    exact L x rest a h1 h2 h3
