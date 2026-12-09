namespace Autoprize

structure PWgCookieMac21Ring where
  head : Nat
  tail : Nat

def PWgCookieMac21Push (r : PWgCookieMac21Ring) : PWgCookieMac21Ring :=
  if r.tail - r.head < 148 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgCookieMac21Ring, r.head ≤ r.tail → r.tail - r.head ≤ 148 →
    (PWgCookieMac21Push r).head ≤ (PWgCookieMac21Push r).tail ∧
    (PWgCookieMac21Push r).tail - (PWgCookieMac21Push r).head ≤ 148

end Autoprize
