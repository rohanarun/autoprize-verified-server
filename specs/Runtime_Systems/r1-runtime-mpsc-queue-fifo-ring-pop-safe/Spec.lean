namespace Autoprize

structure PMpscQueueFifo2Ring where
  head : Nat
  tail : Nat

def PMpscQueueFifo2Pop (r : PMpscQueueFifo2Ring) : PMpscQueueFifo2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PMpscQueueFifo2Ring, r.head ≤ r.tail →
    (PMpscQueueFifo2Pop r).head ≤ (PMpscQueueFifo2Pop r).tail ∧ r.head ≤ (PMpscQueueFifo2Pop r).head

end Autoprize
