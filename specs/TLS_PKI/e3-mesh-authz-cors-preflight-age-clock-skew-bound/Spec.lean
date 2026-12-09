namespace Autoprize

def PCorsPreflightAge8TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 600 ∧ now ≤ exp + 600)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 600 < now → PCorsPreflightAge8TimeOk now nbf exp = false

end Autoprize
