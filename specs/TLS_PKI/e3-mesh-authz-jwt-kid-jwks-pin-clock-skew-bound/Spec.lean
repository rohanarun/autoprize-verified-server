namespace Autoprize

def PJwtKidJwksPin8TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 1 ∧ now ≤ exp + 1)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 1 < now → PJwtKidJwksPin8TimeOk now nbf exp = false

end Autoprize
