namespace Autoprize

structure PWgCryptokeyRoute1Ring where
  head : Nat
  tail : Nat

def PWgCryptokeyRoute1Push (r : PWgCryptokeyRoute1Ring) : PWgCryptokeyRoute1Ring :=
  if r.tail - r.head < 256 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgCryptokeyRoute1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 256 →
    (PWgCryptokeyRoute1Push r).head ≤ (PWgCryptokeyRoute1Push r).tail ∧
    (PWgCryptokeyRoute1Push r).tail - (PWgCryptokeyRoute1Push r).head ≤ 256

end Autoprize
