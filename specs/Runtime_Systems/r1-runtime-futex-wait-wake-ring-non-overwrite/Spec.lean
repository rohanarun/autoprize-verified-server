namespace Autoprize

structure PFutexWaitWake1Ring where
  head : Nat
  tail : Nat

def PFutexWaitWake1Push (r : PFutexWaitWake1Ring) : PFutexWaitWake1Ring :=
  if r.tail - r.head < 256 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PFutexWaitWake1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 256 →
    (PFutexWaitWake1Push r).head ≤ (PFutexWaitWake1Push r).tail ∧
    (PFutexWaitWake1Push r).tail - (PFutexWaitWake1Push r).head ≤ 256

end Autoprize
