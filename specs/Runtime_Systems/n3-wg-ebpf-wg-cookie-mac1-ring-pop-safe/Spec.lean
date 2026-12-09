namespace Autoprize

structure PWgCookieMac12Ring where
  head : Nat
  tail : Nat

def PWgCookieMac12Pop (r : PWgCookieMac12Ring) : PWgCookieMac12Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgCookieMac12Ring, r.head ≤ r.tail →
    (PWgCookieMac12Pop r).head ≤ (PWgCookieMac12Pop r).tail ∧ r.head ≤ (PWgCookieMac12Pop r).head

end Autoprize
