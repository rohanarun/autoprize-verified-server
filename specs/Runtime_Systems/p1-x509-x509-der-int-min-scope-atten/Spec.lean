namespace Autoprize

def PX509DerIntMin6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509DerIntMin6Attenuate p r ≤ p ∧ PX509DerIntMin6Attenuate p r ≤ r

end Autoprize
