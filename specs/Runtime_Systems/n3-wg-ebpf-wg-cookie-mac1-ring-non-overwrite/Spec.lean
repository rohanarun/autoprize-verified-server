namespace Autoprize

structure PWgCookieMac11Ring where
  head : Nat
  tail : Nat

def PWgCookieMac11Push (r : PWgCookieMac11Ring) : PWgCookieMac11Ring :=
  if r.tail - r.head < 148 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgCookieMac11Ring, r.head ≤ r.tail → r.tail - r.head ≤ 148 →
    (PWgCookieMac11Push r).head ≤ (PWgCookieMac11Push r).tail ∧
    (PWgCookieMac11Push r).tail - (PWgCookieMac11Push r).head ≤ 148

end Autoprize
