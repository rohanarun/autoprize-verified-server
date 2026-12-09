namespace Autoprize

def POauth2ScopeSub6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, POauth2ScopeSub6Attenuate p r ≤ p ∧ POauth2ScopeSub6Attenuate p r ≤ r

end Autoprize
