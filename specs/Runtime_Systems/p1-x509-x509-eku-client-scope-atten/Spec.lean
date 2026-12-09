namespace Autoprize

def PX509EkuClient6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509EkuClient6Attenuate p r ≤ p ∧ PX509EkuClient6Attenuate p r ≤ r

end Autoprize
