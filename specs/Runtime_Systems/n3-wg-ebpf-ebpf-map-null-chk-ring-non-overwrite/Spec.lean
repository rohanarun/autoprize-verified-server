namespace Autoprize

structure PEbpfMapNullChk1Ring where
  head : Nat
  tail : Nat

def PEbpfMapNullChk1Push (r : PEbpfMapNullChk1Ring) : PEbpfMapNullChk1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfMapNullChk1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PEbpfMapNullChk1Push r).head ≤ (PEbpfMapNullChk1Push r).tail ∧
    (PEbpfMapNullChk1Push r).tail - (PEbpfMapNullChk1Push r).head ≤ 1024

end Autoprize
