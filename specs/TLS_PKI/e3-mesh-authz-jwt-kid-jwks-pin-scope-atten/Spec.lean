namespace Autoprize

def PJwtKidJwksPin6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PJwtKidJwksPin6Attenuate p r ≤ p ∧ PJwtKidJwksPin6Attenuate p r ≤ r

end Autoprize
