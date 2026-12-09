namespace Autoprize

def PX509NcPermitted6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509NcPermitted6Attenuate p r ≤ p ∧ PX509NcPermitted6Attenuate p r ≤ r

end Autoprize
