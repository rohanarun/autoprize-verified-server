namespace Autoprize

def PCorsPreflightAge6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PCorsPreflightAge6Attenuate p r ≤ p ∧ PCorsPreflightAge6Attenuate p r ≤ r

end Autoprize
