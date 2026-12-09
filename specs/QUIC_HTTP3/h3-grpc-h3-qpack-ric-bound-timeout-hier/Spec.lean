namespace Autoprize

def PH3QpackRicBound8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PH3QpackRicBound8ChildBudget parent elapsed cap ≤ parent ∧
    PH3QpackRicBound8ChildBudget parent elapsed cap ≤ cap

end Autoprize
