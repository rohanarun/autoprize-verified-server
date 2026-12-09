namespace Autoprize

def PPathTraversalJail6Attenuate (parent req : Nat) : Nat := parent &&& req

def Statement : Prop :=
  ∀ p r : Nat, PPathTraversalJail6Attenuate p r ≤ p ∧ PPathTraversalJail6Attenuate p r ≤ r

end Autoprize
