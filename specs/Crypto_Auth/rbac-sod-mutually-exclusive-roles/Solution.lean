-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1185)

import Spec
open Autoprize

theorem step_valid (conflicts : Nat → Nat → Bool) (roles : List Nat) (op : SodOp)
    (h : sodValid conflicts roles) : sodValid conflicts (stepSod conflicts roles op) := by
  cases op with
  | assign r =>
    simp only [stepSod]
    split
    · rename_i hn
      simp [noConflictWith] at hn
      intro x y hx hy hxy
      rcases List.mem_cons.mp hx with rfl | hx' <;> rcases List.mem_cons.mp hy with rfl | hy'
      · exact absurd rfl hxy
      · exact (hn y hy').1
      · exact (hn x hx').2
      · exact h x y hx' hy' hxy
    · exact h
  | revoke r =>
    intro x y hx hy hxy
    simp only [stepSod, List.mem_filter] at hx hy
    exact h x y hx.1 hy.1 hxy

theorem fold_valid (conflicts : Nat → Nat → Bool) : ∀ (ops : List SodOp) (roles : List Nat),
    sodValid conflicts roles → sodValid conflicts (ops.foldl (stepSod conflicts) roles) := by
  intro ops
  induction ops with
  | nil => intro roles h; exact h
  | cons op ops ih =>
    intro roles h
    simp only [List.foldl_cons]
    exact ih _ (step_valid conflicts roles op h)

theorem solution : Autoprize.Statement := by
  intro conflicts ops _
  exact fold_valid conflicts ops [] (fun x y hx => by simp at hx)
