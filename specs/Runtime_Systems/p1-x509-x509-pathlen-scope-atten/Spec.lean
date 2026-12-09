namespace Autoprize

def PX509Pathlen6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509Pathlen6Attenuate p r ≤ p ∧ PX509Pathlen6Attenuate p r ≤ r

end Autoprize
