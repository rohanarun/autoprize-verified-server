namespace Autoprize

def PX509SanWildcard6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509SanWildcard6Attenuate p r ≤ p ∧ PX509SanWildcard6Attenuate p r ≤ r

end Autoprize
