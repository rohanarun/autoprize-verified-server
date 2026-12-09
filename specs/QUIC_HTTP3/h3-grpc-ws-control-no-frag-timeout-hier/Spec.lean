namespace Autoprize

def PWsControlNoFrag8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PWsControlNoFrag8ChildBudget parent elapsed cap ≤ parent ∧
    PWsControlNoFrag8ChildBudget parent elapsed cap ≤ cap

end Autoprize
