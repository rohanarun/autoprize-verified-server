-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1173)

import Spec
open Autoprize

theorem obs (v : Nat) : ∀ bs : List Bucket, boundsSorted bs → countsSorted bs →
    boundsSorted (observeOne v bs) ∧ countsSorted (observeOne v bs) := by
  intro bs
  induction bs with
  | nil => intros; exact ⟨trivial, trivial⟩
  | cons b1 rest ih =>
    intro hb hc
    cases rest with
    | nil => simp [observeOne, boundsSorted, countsSorted]
    | cons b2 rest' =>
      simp only [boundsSorted, countsSorted] at hb hc
      have ⟨ih1, ih2⟩ := ih hb.2 hc.2
      simp only [observeOne, List.map_cons] at ih1 ih2 ⊢
      refine ⟨⟨?_, ih1⟩, ⟨?_, ih2⟩⟩
      · split <;> split <;> simp_all
      · split <;> split <;> simp_all <;> omega

theorem fl : ∀ (vs : List Nat) (bs : List Bucket), boundsSorted bs → countsSorted bs →
    boundsSorted (vs.foldl (fun acc v => observeOne v acc) bs) ∧
    countsSorted (vs.foldl (fun acc v => observeOne v acc) bs) := by
  intro vs
  induction vs with
  | nil => intro bs hb hc; exact ⟨hb, hc⟩
  | cons v vs ih =>
    intro bs hb hc
    simp only [List.foldl_cons]
    have ⟨a, b⟩ := obs v bs hb hc
    exact ih _ a b

theorem solution : Autoprize.Statement := by
  intro bs vs hb hc
  exact fl vs bs hb hc
