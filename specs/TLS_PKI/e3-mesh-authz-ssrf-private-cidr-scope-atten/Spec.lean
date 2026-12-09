namespace Autoprize

def PSsrfPrivateCidr6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PSsrfPrivateCidr6Attenuate p r ≤ p ∧ PSsrfPrivateCidr6Attenuate p r ≤ r

end Autoprize
