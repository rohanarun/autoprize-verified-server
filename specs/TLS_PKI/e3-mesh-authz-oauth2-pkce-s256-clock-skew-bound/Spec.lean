namespace Autoprize

def POauth2PkceS2568TimeOk (now nbf exp : Nat) : Bool :=
  decide (nbf ≤ now + 1 ∧ now ≤ exp + 1)

def Statement : Prop :=
  ∀ now nbf exp : Nat, exp + 1 < now → POauth2PkceS2568TimeOk now nbf exp = false

end Autoprize
