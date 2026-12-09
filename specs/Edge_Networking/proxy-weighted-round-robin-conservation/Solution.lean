-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1122)

import Spec
open Autoprize

theorem sc_add : ∀ ns : List SwrrNode, sumCurrent (addStaticWeights ns) = sumCurrent ns + sumStatic ns := by
  intro ns
  induction ns with
  | nil => simp [sumCurrent, sumStatic, addStaticWeights]
  | cons n ns ih => simp only [addStaticWeights, sumCurrent, sumStatic, ih]; omega

theorem len_add : ∀ ns : List SwrrNode, (addStaticWeights ns).length = ns.length := by
  intro ns
  induction ns with
  | nil => rfl
  | cons n ns ih => simp only [addStaticWeights, List.length_cons, ih]

theorem sc_sub (d : Int) : ∀ (ns : List SwrrNode) (i : Nat), i < ns.length →
    sumCurrent (subtractAt i d ns) = sumCurrent ns - d := by
  intro ns
  induction ns with
  | nil => intro i h; simp at h
  | cons n ns ih =>
    intro i h
    cases i with
    | zero => simp only [subtractAt, sumCurrent]; omega
    | succ i =>
      have := ih i (by simp at h; omega)
      simp only [subtractAt, sumCurrent]
      omega

theorem solution : Autoprize.Statement := by
  intro nodes i hi h0
  unfold swrrRound
  dsimp only
  rw [sc_sub _ _ _ (by rw [len_add]; exact hi), sc_add, h0]
  omega
