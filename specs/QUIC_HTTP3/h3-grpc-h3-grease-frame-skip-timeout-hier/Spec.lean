namespace Autoprize

def PH3GreaseFrameSkip8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PH3GreaseFrameSkip8ChildBudget parent elapsed cap ≤ parent ∧
    PH3GreaseFrameSkip8ChildBudget parent elapsed cap ≤ cap

end Autoprize
