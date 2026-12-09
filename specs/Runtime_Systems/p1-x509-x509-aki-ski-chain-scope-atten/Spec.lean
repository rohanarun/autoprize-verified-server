namespace Autoprize

def PX509AkiSkiChain6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PX509AkiSkiChain6Attenuate p r ≤ p ∧ PX509AkiSkiChain6Attenuate p r ≤ r

end Autoprize
