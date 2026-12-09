namespace Autoprize

structure PIouringSqWrap1Ring where
  head : Nat
  tail : Nat

def PIouringSqWrap1Push (r : PIouringSqWrap1Ring) : PIouringSqWrap1Ring :=
  if r.tail - r.head < 4096 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PIouringSqWrap1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 4096 →
    (PIouringSqWrap1Push r).head ≤ (PIouringSqWrap1Push r).tail ∧
    (PIouringSqWrap1Push r).tail - (PIouringSqWrap1Push r).head ≤ 4096

end Autoprize
