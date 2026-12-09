namespace Autoprize

def PJwtAlgNoneRej6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PJwtAlgNoneRej6Attenuate p r ≤ p ∧ PJwtAlgNoneRej6Attenuate p r ≤ r

end Autoprize
