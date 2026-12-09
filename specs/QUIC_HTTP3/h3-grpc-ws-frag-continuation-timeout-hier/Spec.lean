namespace Autoprize

def PWsFragContinuation8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PWsFragContinuation8ChildBudget parent elapsed cap ≤ parent ∧
    PWsFragContinuation8ChildBudget parent elapsed cap ≤ cap

end Autoprize
