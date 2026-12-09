namespace Autoprize

structure PHazardPtrRetire2Ring where
  head : Nat
  tail : Nat

def PHazardPtrRetire2Pop (r : PHazardPtrRetire2Ring) : PHazardPtrRetire2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PHazardPtrRetire2Ring, r.head ≤ r.tail →
    (PHazardPtrRetire2Pop r).head ≤ (PHazardPtrRetire2Pop r).tail ∧ r.head ≤ (PHazardPtrRetire2Pop r).head

end Autoprize
