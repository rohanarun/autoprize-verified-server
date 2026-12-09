namespace Autoprize

def PWafSqliParam6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PWafSqliParam6Attenuate p r ≤ p ∧ PWafSqliParam6Attenuate p r ≤ r

end Autoprize
