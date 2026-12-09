namespace Autoprize

def PX509DerCanonical6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509DerCanonical6Attenuate p r ≤ p ∧ PX509DerCanonical6Attenuate p r ≤ r

end Autoprize
