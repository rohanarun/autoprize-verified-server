namespace Autoprize

def PX509DerBool6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509DerBool6Attenuate p r ≤ p ∧ PX509DerBool6Attenuate p r ≤ r

end Autoprize
