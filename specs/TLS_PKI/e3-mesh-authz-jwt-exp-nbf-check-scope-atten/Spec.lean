namespace Autoprize

def PJwtExpNbfCheck6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PJwtExpNbfCheck6Attenuate p r ≤ p ∧ PJwtExpNbfCheck6Attenuate p r ≤ r

end Autoprize
