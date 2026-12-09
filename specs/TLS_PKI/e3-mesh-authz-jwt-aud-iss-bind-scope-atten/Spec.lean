namespace Autoprize

def PJwtAudIssBind6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PJwtAudIssBind6Attenuate p r ≤ p ∧ PJwtAudIssBind6Attenuate p r ≤ r

end Autoprize
