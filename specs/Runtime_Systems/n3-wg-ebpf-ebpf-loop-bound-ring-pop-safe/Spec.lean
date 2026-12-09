namespace Autoprize

structure PEbpfLoopBound2Ring where
  head : Nat
  tail : Nat

def PEbpfLoopBound2Pop (r : PEbpfLoopBound2Ring) : PEbpfLoopBound2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfLoopBound2Ring, r.head ≤ r.tail →
    (PEbpfLoopBound2Pop r).head ≤ (PEbpfLoopBound2Pop r).tail ∧ r.head ≤ (PEbpfLoopBound2Pop r).head

end Autoprize
