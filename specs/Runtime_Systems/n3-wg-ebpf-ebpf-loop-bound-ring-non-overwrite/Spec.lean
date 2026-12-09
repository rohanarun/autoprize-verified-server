namespace Autoprize

structure PEbpfLoopBound1Ring where
  head : Nat
  tail : Nat

def PEbpfLoopBound1Push (r : PEbpfLoopBound1Ring) : PEbpfLoopBound1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfLoopBound1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PEbpfLoopBound1Push r).head ≤ (PEbpfLoopBound1Push r).tail ∧
    (PEbpfLoopBound1Push r).tail - (PEbpfLoopBound1Push r).head ≤ 1024

end Autoprize
