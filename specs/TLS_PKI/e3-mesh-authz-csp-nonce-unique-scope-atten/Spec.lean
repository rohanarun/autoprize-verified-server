namespace Autoprize

def PCspNonceUnique6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PCspNonceUnique6Attenuate p r ≤ p ∧ PCspNonceUnique6Attenuate p r ≤ r

end Autoprize
