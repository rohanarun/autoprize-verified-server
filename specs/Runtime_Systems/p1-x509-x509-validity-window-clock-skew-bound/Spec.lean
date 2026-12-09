namespace Autoprize

def PX509ValidityWindow8TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 10 ∧ now ≤ exp + 10)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 10 < now → PX509ValidityWindow8TimeOk now nbf exp = false

end Autoprize
