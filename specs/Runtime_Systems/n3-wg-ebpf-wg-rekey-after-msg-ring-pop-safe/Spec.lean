namespace Autoprize

structure PWgRekeyAfterMsg2Ring where
  head : Nat
  tail : Nat

def PWgRekeyAfterMsg2Pop (r : PWgRekeyAfterMsg2Ring) : PWgRekeyAfterMsg2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgRekeyAfterMsg2Ring, r.head ≤ r.tail →
    (PWgRekeyAfterMsg2Pop r).head ≤ (PWgRekeyAfterMsg2Pop r).tail ∧ r.head ≤ (PWgRekeyAfterMsg2Pop r).head

end Autoprize
