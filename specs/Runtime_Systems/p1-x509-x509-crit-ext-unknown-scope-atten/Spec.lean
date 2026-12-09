namespace Autoprize

def PX509CritExtUnknown6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509CritExtUnknown6Attenuate p r ≤ p ∧ PX509CritExtUnknown6Attenuate p r ≤ r

end Autoprize
