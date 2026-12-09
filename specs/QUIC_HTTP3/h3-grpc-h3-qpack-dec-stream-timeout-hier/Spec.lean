namespace Autoprize

def PH3QpackDecStream8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PH3QpackDecStream8ChildBudget parent elapsed cap ≤ parent ∧
    PH3QpackDecStream8ChildBudget parent elapsed cap ≤ cap

end Autoprize
