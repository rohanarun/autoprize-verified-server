namespace Autoprize

def PX509SanIpV46Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509SanIpV46Attenuate p r ≤ p ∧ PX509SanIpV46Attenuate p r ≤ r

end Autoprize
