namespace Autoprize

def PX509SelfSignedRoot6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509SelfSignedRoot6Attenuate p r ≤ p ∧ PX509SelfSignedRoot6Attenuate p r ≤ r

end Autoprize
