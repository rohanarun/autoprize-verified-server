namespace Autoprize

structure PWgNoiseResp1Ring where
  head : Nat
  tail : Nat

def PWgNoiseResp1Push (r : PWgNoiseResp1Ring) : PWgNoiseResp1Ring :=
  if r.tail - r.head < 92 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgNoiseResp1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 92 →
    (PWgNoiseResp1Push r).head ≤ (PWgNoiseResp1Push r).tail ∧
    (PWgNoiseResp1Push r).tail - (PWgNoiseResp1Push r).head ≤ 92

end Autoprize
