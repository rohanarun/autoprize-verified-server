namespace Autoprize

structure PPrioAgingPos2Ring where
  head : Nat
  tail : Nat

def PPrioAgingPos2Pop (r : PPrioAgingPos2Ring) : PPrioAgingPos2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PPrioAgingPos2Ring, r.head ≤ r.tail →
    (PPrioAgingPos2Pop r).head ≤ (PPrioAgingPos2Pop r).tail ∧ r.head ≤ (PPrioAgingPos2Pop r).head

end Autoprize
