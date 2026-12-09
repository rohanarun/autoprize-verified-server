namespace Autoprize

def PWsCloseHandshake8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PWsCloseHandshake8ChildBudget parent elapsed cap ≤ parent ∧
    PWsCloseHandshake8ChildBudget parent elapsed cap ≤ cap

end Autoprize
