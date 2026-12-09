namespace Autoprize

def POauth2StateCsrf6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, POauth2StateCsrf6Attenuate p r ≤ p ∧ POauth2StateCsrf6Attenuate p r ≤ r

end Autoprize
