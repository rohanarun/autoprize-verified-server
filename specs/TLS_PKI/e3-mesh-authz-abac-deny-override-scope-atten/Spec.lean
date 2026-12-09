namespace Autoprize

def PAbacDenyOverride6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PAbacDenyOverride6Attenuate p r ≤ p ∧ PAbacDenyOverride6Attenuate p r ≤ r

end Autoprize
