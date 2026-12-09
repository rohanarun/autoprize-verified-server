namespace Autoprize

def PX509EkuServer6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509EkuServer6Attenuate p r ≤ p ∧ PX509EkuServer6Attenuate p r ≤ r

end Autoprize
