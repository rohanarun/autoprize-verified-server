namespace Autoprize

structure PEbpfRingbufResv2Ring where
  head : Nat
  tail : Nat

def PEbpfRingbufResv2Pop (r : PEbpfRingbufResv2Ring) : PEbpfRingbufResv2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfRingbufResv2Ring, r.head ≤ r.tail →
    (PEbpfRingbufResv2Pop r).head ≤ (PEbpfRingbufResv2Pop r).tail ∧ r.head ≤ (PEbpfRingbufResv2Pop r).head

end Autoprize
