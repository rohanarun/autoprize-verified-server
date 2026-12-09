namespace Autoprize

def PTenantCtxBound6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PTenantCtxBound6Attenuate p r ≤ p ∧ PTenantCtxBound6Attenuate p r ≤ r

end Autoprize
