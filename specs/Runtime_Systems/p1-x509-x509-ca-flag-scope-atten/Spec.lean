namespace Autoprize

def PX509CaFlag6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509CaFlag6Attenuate p r ≤ p ∧ PX509CaFlag6Attenuate p r ≤ r

end Autoprize
