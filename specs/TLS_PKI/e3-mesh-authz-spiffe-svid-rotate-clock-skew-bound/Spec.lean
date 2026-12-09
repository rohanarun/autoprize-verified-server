namespace Autoprize

def PSpiffeSvidRotate8TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 300 ∧ now ≤ exp + 300)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 300 < now → PSpiffeSvidRotate8TimeOk now nbf exp = false

end Autoprize
