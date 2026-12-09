namespace Autoprize

def PX509CrossSignLoop6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509CrossSignLoop6Attenuate p r ≤ p ∧ PX509CrossSignLoop6Attenuate p r ≤ r

end Autoprize
