namespace Autoprize

structure PWgNoiseResp2Ring where
  head : Nat
  tail : Nat

def PWgNoiseResp2Pop (r : PWgNoiseResp2Ring) : PWgNoiseResp2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgNoiseResp2Ring, r.head ≤ r.tail →
    (PWgNoiseResp2Pop r).head ≤ (PWgNoiseResp2Pop r).tail ∧ r.head ≤ (PWgNoiseResp2Pop r).head

end Autoprize
