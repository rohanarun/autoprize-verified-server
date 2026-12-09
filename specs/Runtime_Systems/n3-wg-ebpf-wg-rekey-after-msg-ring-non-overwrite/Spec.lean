namespace Autoprize

structure PWgRekeyAfterMsg1Ring where
  head : Nat
  tail : Nat

def PWgRekeyAfterMsg1Push (r : PWgRekeyAfterMsg1Ring) : PWgRekeyAfterMsg1Ring :=
  if r.tail - r.head < 65536 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgRekeyAfterMsg1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 65536 →
    (PWgRekeyAfterMsg1Push r).head ≤ (PWgRekeyAfterMsg1Push r).tail ∧
    (PWgRekeyAfterMsg1Push r).tail - (PWgRekeyAfterMsg1Push r).head ≤ 65536

end Autoprize
