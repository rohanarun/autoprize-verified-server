namespace Autoprize

structure Lease where
  start : Nat
  expire : Nat

def ActiveAt (delta : Nat) (l : Lease) (t : Nat) : Prop :=
  l.start ≤ t ∧ t ≤ l.expire + delta

def Statement : Prop :=
  ∀ (delta : Nat) (l1 l2 : Lease) (t : Nat),
    l1.expire + delta < l2.start →
    ¬ (ActiveAt delta l1 t ∧ ActiveAt delta l2 t)

end Autoprize