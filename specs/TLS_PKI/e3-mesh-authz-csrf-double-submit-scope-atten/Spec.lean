namespace Autoprize

def PCsrfDoubleSubmit6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PCsrfDoubleSubmit6Attenuate p r ≤ p ∧ PCsrfDoubleSubmit6Attenuate p r ≤ r

end Autoprize
