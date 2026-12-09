namespace Autoprize

def PCorsOriginExact6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PCorsOriginExact6Attenuate p r ≤ p ∧ PCorsOriginExact6Attenuate p r ≤ r

end Autoprize
