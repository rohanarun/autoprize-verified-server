namespace Autoprize

def PX509ValidityWindow6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509ValidityWindow6Attenuate p r ≤ p ∧ PX509ValidityWindow6Attenuate p r ≤ r

end Autoprize
