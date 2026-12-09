namespace Autoprize

def PProxyRetryBudget8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyRetryBudget8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyRetryBudget8ChildBudget parent elapsed cap ≤ cap

end Autoprize
