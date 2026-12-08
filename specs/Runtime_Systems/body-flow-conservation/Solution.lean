-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #19)

import Spec

open Autoprize

private theorem foldl_all_true (edges : List FlowEdge) (a : Int) :
    edges.foldl
      (fun acc e =>
        acc + (if true then e.flow else 0) - (if true then e.flow else 0))
      a = a := by
  induction edges generalizing a with
  | nil => rfl
  | cons e es ih =>
    simp only [List.foldl_cons, ↓reduceIte]
    have h : a + e.flow - e.flow = a := by omega
    rw [h]
    exact ih a

private theorem foldl_net_eq_cut (edges : List FlowEdge) (inSub : Nat → Bool) (a b c : Int)
    (h : a = b - c) :
    edges.foldl
      (fun acc e =>
        acc + (if inSub e.dst then e.flow else 0) - (if inSub e.src then e.flow else 0))
      a =
    edges.foldl
      (fun acc e => acc + (if !inSub e.src && inSub e.dst then e.flow else 0))
      b -
    edges.foldl
      (fun acc e => acc + (if inSub e.src && !inSub e.dst then e.flow else 0))
      c := by
  induction edges generalizing a b c with
  | nil => exact h
  | cons e es ih =>
    simp only [List.foldl_cons]
    apply ih
    cases hsrc : inSub e.src <;> cases hdst : inSub e.dst <;> simp <;> omega

theorem solution : Autoprize.Statement := by
  constructor
  · intro edges
    exact foldl_all_true edges 0
  · intro edges inSub
    exact foldl_net_eq_cut edges inSub 0 0 0 rfl
