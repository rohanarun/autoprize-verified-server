namespace Autoprize

def PRbacDefaultDeny6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PRbacDefaultDeny6Attenuate p r ≤ p ∧ PRbacDefaultDeny6Attenuate p r ≤ r

end Autoprize
