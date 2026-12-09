namespace Autoprize

def PX509SanIpV66Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509SanIpV66Attenuate p r ≤ p ∧ PX509SanIpV66Attenuate p r ≤ r

end Autoprize
