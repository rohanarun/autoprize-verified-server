namespace Autoprize

structure PWgTai64nMono2Ring where
  head : Nat
  tail : Nat

def PWgTai64nMono2Pop (r : PWgTai64nMono2Ring) : PWgTai64nMono2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgTai64nMono2Ring, r.head ≤ r.tail →
    (PWgTai64nMono2Pop r).head ≤ (PWgTai64nMono2Pop r).tail ∧ r.head ≤ (PWgTai64nMono2Pop r).head

end Autoprize
