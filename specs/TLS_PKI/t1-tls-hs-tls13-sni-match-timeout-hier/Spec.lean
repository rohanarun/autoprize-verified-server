namespace Autoprize

def PTls13SniMatch8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PTls13SniMatch8ChildBudget parent elapsed cap ≤ parent ∧
    PTls13SniMatch8ChildBudget parent elapsed cap ≤ cap

end Autoprize
