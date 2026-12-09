namespace Autoprize

def PSpiffeSvidRotate6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PSpiffeSvidRotate6Attenuate p r ≤ p ∧ PSpiffeSvidRotate6Attenuate p r ≤ r

end Autoprize
