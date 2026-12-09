namespace Autoprize

structure PSeqlockEvenRead2Ring where
  head : Nat
  tail : Nat

def PSeqlockEvenRead2Pop (r : PSeqlockEvenRead2Ring) : PSeqlockEvenRead2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PSeqlockEvenRead2Ring, r.head ≤ r.tail →
    (PSeqlockEvenRead2Pop r).head ≤ (PSeqlockEvenRead2Pop r).tail ∧ r.head ≤ (PSeqlockEvenRead2Pop r).head

end Autoprize
