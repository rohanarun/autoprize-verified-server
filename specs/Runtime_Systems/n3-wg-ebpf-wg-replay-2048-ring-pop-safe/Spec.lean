namespace Autoprize

structure PWgReplay20482Ring where
  head : Nat
  tail : Nat

def PWgReplay20482Pop (r : PWgReplay20482Ring) : PWgReplay20482Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PWgReplay20482Ring, r.head ≤ r.tail →
    (PWgReplay20482Pop r).head ≤ (PWgReplay20482Pop r).tail ∧ r.head ≤ (PWgReplay20482Pop r).head

end Autoprize
