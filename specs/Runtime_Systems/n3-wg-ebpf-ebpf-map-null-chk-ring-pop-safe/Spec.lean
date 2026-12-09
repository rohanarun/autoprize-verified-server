namespace Autoprize

structure PEbpfMapNullChk2Ring where
  head : Nat
  tail : Nat

def PEbpfMapNullChk2Pop (r : PEbpfMapNullChk2Ring) : PEbpfMapNullChk2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfMapNullChk2Ring, r.head ≤ r.tail →
    (PEbpfMapNullChk2Pop r).head ≤ (PEbpfMapNullChk2Pop r).tail ∧ r.head ≤ (PEbpfMapNullChk2Pop r).head

end Autoprize
