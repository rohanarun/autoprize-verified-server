namespace Autoprize

structure PWgReplay20481Ring where
  head : Nat
  tail : Nat

def PWgReplay20481Push (r : PWgReplay20481Ring) : PWgReplay20481Ring :=
  if r.tail - r.head < 2048 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PWgReplay20481Ring, r.head ≤ r.tail → r.tail - r.head ≤ 2048 →
    (PWgReplay20481Push r).head ≤ (PWgReplay20481Push r).tail ∧
    (PWgReplay20481Push r).tail - (PWgReplay20481Push r).head ≤ 2048

end Autoprize
