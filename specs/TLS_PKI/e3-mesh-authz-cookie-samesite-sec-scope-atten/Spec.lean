namespace Autoprize

def PCookieSamesiteSec6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PCookieSamesiteSec6Attenuate p r ≤ p ∧ PCookieSamesiteSec6Attenuate p r ≤ r

end Autoprize
