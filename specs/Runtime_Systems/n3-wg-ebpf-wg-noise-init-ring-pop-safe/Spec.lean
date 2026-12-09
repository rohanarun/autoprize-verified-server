namespace Autoprize

structure PWgNoiseInit2Ring where
  head : Nat
  tail : Nat

def PWgNoiseInit2Pop (r : PWgNoiseInit2Ring) : PWgNoiseInit2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgNoiseInit2Ring, r.head ≤ r.tail →
    (PWgNoiseInit2Pop r).head ≤ (PWgNoiseInit2Pop r).tail ∧ r.head ≤ (PWgNoiseInit2Pop r).head

end Autoprize
