namespace Autoprize

def PX509NcExcluded6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509NcExcluded6Attenuate p r ≤ p ∧ PX509NcExcluded6Attenuate p r ≤ r

end Autoprize
