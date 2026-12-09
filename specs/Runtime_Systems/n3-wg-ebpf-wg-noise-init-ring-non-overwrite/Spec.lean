namespace Autoprize

structure PWgNoiseInit1Ring where
  head : Nat
  tail : Nat

def PWgNoiseInit1Push (r : PWgNoiseInit1Ring) : PWgNoiseInit1Ring :=
  if r.tail - r.head < 148 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgNoiseInit1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 148 →
    (PWgNoiseInit1Push r).head ≤ (PWgNoiseInit1Push r).tail ∧
    (PWgNoiseInit1Push r).tail - (PWgNoiseInit1Push r).head ≤ 148

end Autoprize
