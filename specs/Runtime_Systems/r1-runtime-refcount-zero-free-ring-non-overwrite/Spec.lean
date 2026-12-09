namespace Autoprize

structure PRefcountZeroFree1Ring where
  head : Nat
  tail : Nat

def PRefcountZeroFree1Push (r : PRefcountZeroFree1Ring) : PRefcountZeroFree1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PRefcountZeroFree1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PRefcountZeroFree1Push r).head ≤ (PRefcountZeroFree1Push r).tail ∧
    (PRefcountZeroFree1Push r).tail - (PRefcountZeroFree1Push r).head ≤ 1024

end Autoprize
