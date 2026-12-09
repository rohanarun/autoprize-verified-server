namespace Autoprize

def POauth2PkceS2566Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, POauth2PkceS2566Attenuate p r ≤ p ∧ POauth2PkceS2566Attenuate p r ≤ r

end Autoprize
