namespace Autoprize

structure PIouringSqWrap2Ring where
  head : Nat
  tail : Nat

def PIouringSqWrap2Pop (r : PIouringSqWrap2Ring) : PIouringSqWrap2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PIouringSqWrap2Ring, r.head ≤ r.tail →
    (PIouringSqWrap2Pop r).head ≤ (PIouringSqWrap2Pop r).tail ∧ r.head ≤ (PIouringSqWrap2Pop r).head

end Autoprize
