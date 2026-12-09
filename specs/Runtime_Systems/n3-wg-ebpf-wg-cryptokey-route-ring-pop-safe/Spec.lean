namespace Autoprize

structure PWgCryptokeyRoute2Ring where
  head : Nat
  tail : Nat

def PWgCryptokeyRoute2Pop (r : PWgCryptokeyRoute2Ring) : PWgCryptokeyRoute2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgCryptokeyRoute2Ring, r.head ≤ r.tail →
    (PWgCryptokeyRoute2Pop r).head ≤ (PWgCryptokeyRoute2Pop r).tail ∧ r.head ≤ (PWgCryptokeyRoute2Pop r).head

end Autoprize
