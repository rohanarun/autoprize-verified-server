namespace Autoprize

structure PFutexWaitWake2Ring where
  head : Nat
  tail : Nat

def PFutexWaitWake2Pop (r : PFutexWaitWake2Ring) : PFutexWaitWake2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PFutexWaitWake2Ring, r.head ≤ r.tail →
    (PFutexWaitWake2Pop r).head ≤ (PFutexWaitWake2Pop r).tail ∧ r.head ≤ (PFutexWaitWake2Pop r).head

end Autoprize
