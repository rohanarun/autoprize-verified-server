namespace Autoprize

structure PRefcountZeroFree2Ring where
  head : Nat
  tail : Nat

def PRefcountZeroFree2Pop (r : PRefcountZeroFree2Ring) : PRefcountZeroFree2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PRefcountZeroFree2Ring, r.head ≤ r.tail →
    (PRefcountZeroFree2Pop r).head ≤ (PRefcountZeroFree2Pop r).tail ∧ r.head ≤ (PRefcountZeroFree2Pop r).head

end Autoprize
