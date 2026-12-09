namespace Autoprize

structure PEbpfRegTnumRange1Ring where
  head : Nat
  tail : Nat

def PEbpfRegTnumRange1Push (r : PEbpfRegTnumRange1Ring) : PEbpfRegTnumRange1Ring :=
  if r.tail - r.head < 4096 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfRegTnumRange1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 4096 →
    (PEbpfRegTnumRange1Push r).head ≤ (PEbpfRegTnumRange1Push r).tail ∧
    (PEbpfRegTnumRange1Push r).tail - (PEbpfRegTnumRange1Push r).head ≤ 4096

end Autoprize
