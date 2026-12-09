namespace Autoprize

structure PEbpfRingbufResv1Ring where
  head : Nat
  tail : Nat

def PEbpfRingbufResv1Push (r : PEbpfRingbufResv1Ring) : PEbpfRingbufResv1Ring :=
  if r.tail - r.head < 4096 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfRingbufResv1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 4096 →
    (PEbpfRingbufResv1Push r).head ≤ (PEbpfRingbufResv1Push r).tail ∧
    (PEbpfRingbufResv1Push r).tail - (PEbpfRingbufResv1Push r).head ≤ 4096

end Autoprize
