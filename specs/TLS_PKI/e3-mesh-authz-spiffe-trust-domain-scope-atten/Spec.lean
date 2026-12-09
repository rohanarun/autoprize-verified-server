namespace Autoprize

def PSpiffeTrustDomain6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PSpiffeTrustDomain6Attenuate p r ≤ p ∧ PSpiffeTrustDomain6Attenuate p r ≤ r

end Autoprize
