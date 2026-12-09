namespace Autoprize

structure PPrioAgingPos1Ring where
  head : Nat
  tail : Nat

def PPrioAgingPos1Push (r : PPrioAgingPos1Ring) : PPrioAgingPos1Ring :=
  if r.tail - r.head < 64 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PPrioAgingPos1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 64 →
    (PPrioAgingPos1Push r).head ≤ (PPrioAgingPos1Push r).tail ∧
    (PPrioAgingPos1Push r).tail - (PPrioAgingPos1Push r).head ≤ 64

end Autoprize
