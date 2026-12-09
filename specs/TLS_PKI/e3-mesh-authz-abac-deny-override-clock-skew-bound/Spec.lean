namespace Autoprize

def PAbacDenyOverride8TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 2 ∧ now ≤ exp + 2)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 2 < now → PAbacDenyOverride8TimeOk now nbf exp = false

end Autoprize
