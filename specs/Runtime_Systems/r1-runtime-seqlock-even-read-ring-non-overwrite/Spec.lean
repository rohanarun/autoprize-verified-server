namespace Autoprize

structure PSeqlockEvenRead1Ring where
  head : Nat
  tail : Nat

def PSeqlockEvenRead1Push (r : PSeqlockEvenRead1Ring) : PSeqlockEvenRead1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PSeqlockEvenRead1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PSeqlockEvenRead1Push r).head ≤ (PSeqlockEvenRead1Push r).tail ∧
    (PSeqlockEvenRead1Push r).tail - (PSeqlockEvenRead1Push r).head ≤ 1024

end Autoprize
