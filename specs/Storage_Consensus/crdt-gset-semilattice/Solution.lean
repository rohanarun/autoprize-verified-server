-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #428)

import Spec
open Autoprize

theorem or_comm_bool (p q : Bool) : (p || q) = (q || p) := by
  cases p <;> cases q <;> rfl

theorem or_assoc_bool (p q r : Bool) : ((p || q) || r) = (p || (q || r)) := by
  cases p <;> cases q <;> cases r <;> rfl

theorem or_self_bool (p : Bool) : (p || p) = p := by
  cases p <;> rfl

theorem or_true_left_bool (p q : Bool) (h : p = true) : (p || q) = true := by
  subst h
  rfl

theorem merge_comm (a b : GSet) (x : Nat) : mergeGSet a b x = mergeGSet b a x := by
  show (a x || b x) = (b x || a x)
  exact or_comm_bool (a x) (b x)

theorem merge_assoc (a b c : GSet) (x : Nat) :
    mergeGSet (mergeGSet a b) c x = mergeGSet a (mergeGSet b c) x := by
  show ((a x || b x) || c x) = (a x || (b x || c x))
  exact or_assoc_bool (a x) (b x) (c x)

theorem merge_idem (a : GSet) (x : Nat) : mergeGSet a a x = a x := by
  show (a x || a x) = a x
  exact or_self_bool (a x)

theorem merge_infl (a b : GSet) (x : Nat) (h : a x = true) : mergeGSet a b x = true := by
  show (a x || b x) = true
  exact or_true_left_bool (a x) (b x) h

theorem solution : Statement :=
  ⟨fun a b x => merge_comm a b x,
   fun a b c x => merge_assoc a b c x,
   fun a x => merge_idem a x,
   fun a b x h => merge_infl a b x h⟩
