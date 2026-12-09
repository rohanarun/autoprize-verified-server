namespace Autoprize

def PJwtExpNbfCheck8TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 30 ∧ now ≤ exp + 30)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 30 < now → PJwtExpNbfCheck8TimeOk now nbf exp = false

end Autoprize
