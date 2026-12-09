namespace Autoprize

def PX509SanDnsExact6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509SanDnsExact6Attenuate p r ≤ p ∧ PX509SanDnsExact6Attenuate p r ≤ r

end Autoprize
