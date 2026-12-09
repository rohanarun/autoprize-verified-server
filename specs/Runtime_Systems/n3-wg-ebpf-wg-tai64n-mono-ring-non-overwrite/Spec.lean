namespace Autoprize

structure PWgTai64nMono1Ring where
  head : Nat
  tail : Nat

def PWgTai64nMono1Push (r : PWgTai64nMono1Ring) : PWgTai64nMono1Ring :=
  if r.tail - r.head < 12 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgTai64nMono1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 12 →
    (PWgTai64nMono1Push r).head ≤ (PWgTai64nMono1Push r).tail ∧
    (PWgTai64nMono1Push r).tail - (PWgTai64nMono1Push r).head ≤ 12

end Autoprize
