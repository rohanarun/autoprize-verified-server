namespace Autoprize

def PTls13PskOnly8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PTls13PskOnly8ChildBudget parent elapsed cap ≤ parent ∧
    PTls13PskOnly8ChildBudget parent elapsed cap ≤ cap

end Autoprize
