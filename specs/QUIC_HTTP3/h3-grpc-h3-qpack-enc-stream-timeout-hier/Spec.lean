namespace Autoprize

def PH3QpackEncStream8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PH3QpackEncStream8ChildBudget parent elapsed cap ≤ parent ∧
    PH3QpackEncStream8ChildBudget parent elapsed cap ≤ cap

end Autoprize
