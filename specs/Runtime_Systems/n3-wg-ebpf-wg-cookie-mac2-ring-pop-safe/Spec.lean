namespace Autoprize

structure PWgCookieMac22Ring where
  head : Nat
  tail : Nat

def PWgCookieMac22Pop (r : PWgCookieMac22Ring) : PWgCookieMac22Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgCookieMac22Ring, r.head ≤ r.tail →
    (PWgCookieMac22Pop r).head ≤ (PWgCookieMac22Pop r).tail ∧ r.head ≤ (PWgCookieMac22Pop r).head

end Autoprize
