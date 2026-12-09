-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #472)

import Spec
open Autoprize

theorem nmax_comm (x y : Nat) : Nat.max x y = Nat.max y x := by
  first
  | omega
  | ((unfold Nat.max; repeat' split) <;> omega)
  | ((simp only [Nat.max_def]; repeat' split) <;> omega)
  | grind [Nat.max]
  | exact Nat.max_comm x y

theorem nmax_assoc (x y z : Nat) :
    Nat.max (Nat.max x y) z = Nat.max x (Nat.max y z) := by
  first
  | omega
  | ((unfold Nat.max; repeat' split) <;> omega)
  | ((simp only [Nat.max_def]; repeat' split) <;> omega)
  | grind [Nat.max]
  | exact Nat.max_assoc x y z

theorem nmax_self (x : Nat) : Nat.max x x = x := by
  first
  | omega
  | ((unfold Nat.max; repeat' split) <;> omega)
  | ((simp only [Nat.max_def]; repeat' split) <;> omega)
  | grind [Nat.max]
  | exact Nat.max_self x

theorem merge_pos_comm (a b : PNCounter) (r : Nat) :
    (mergePN a b).pos r = (mergePN b a).pos r := by
  show Nat.max (a.pos r) (b.pos r) = Nat.max (b.pos r) (a.pos r)
  exact nmax_comm _ _

theorem merge_neg_comm (a b : PNCounter) (r : Nat) :
    (mergePN a b).neg r = (mergePN b a).neg r := by
  show Nat.max (a.neg r) (b.neg r) = Nat.max (b.neg r) (a.neg r)
  exact nmax_comm _ _

theorem merge_pos_assoc (a b c : PNCounter) (r : Nat) :
    (mergePN (mergePN a b) c).pos r = (mergePN a (mergePN b c)).pos r := by
  show Nat.max (Nat.max (a.pos r) (b.pos r)) (c.pos r)
      = Nat.max (a.pos r) (Nat.max (b.pos r) (c.pos r))
  exact nmax_assoc _ _ _

theorem merge_neg_assoc (a b c : PNCounter) (r : Nat) :
    (mergePN (mergePN a b) c).neg r = (mergePN a (mergePN b c)).neg r := by
  show Nat.max (Nat.max (a.neg r) (b.neg r)) (c.neg r)
      = Nat.max (a.neg r) (Nat.max (b.neg r) (c.neg r))
  exact nmax_assoc _ _ _

theorem merge_pos_idem (a : PNCounter) (r : Nat) :
    (mergePN a a).pos r = a.pos r := by
  show Nat.max (a.pos r) (a.pos r) = a.pos r
  exact nmax_self _

theorem merge_neg_idem (a : PNCounter) (r : Nat) :
    (mergePN a a).neg r = a.neg r := by
  show Nat.max (a.neg r) (a.neg r) = a.neg r
  exact nmax_self _

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b r
    exact ⟨merge_pos_comm a b r, merge_neg_comm a b r⟩
  · intro a b c r
    exact ⟨merge_pos_assoc a b c r, merge_neg_assoc a b c r⟩
  · intro a r
    exact ⟨merge_pos_idem a r, merge_neg_idem a r⟩
