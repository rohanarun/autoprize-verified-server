namespace Autoprize

structure PMpscQueueFifo1Ring where
  head : Nat
  tail : Nat

def PMpscQueueFifo1Push (r : PMpscQueueFifo1Ring) : PMpscQueueFifo1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PMpscQueueFifo1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PMpscQueueFifo1Push r).head ≤ (PMpscQueueFifo1Push r).tail ∧
    (PMpscQueueFifo1Push r).tail - (PMpscQueueFifo1Push r).head ≤ 1024

end Autoprize
