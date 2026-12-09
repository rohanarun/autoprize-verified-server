namespace Autoprize

structure PEbpfRegTnumRange2Ring where
  head : Nat
  tail : Nat

def PEbpfRegTnumRange2Pop (r : PEbpfRegTnumRange2Ring) : PEbpfRegTnumRange2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfRegTnumRange2Ring, r.head ≤ r.tail →
    (PEbpfRegTnumRange2Pop r).head ≤ (PEbpfRegTnumRange2Pop r).tail ∧ r.head ≤ (PEbpfRegTnumRange2Pop r).head

end Autoprize
