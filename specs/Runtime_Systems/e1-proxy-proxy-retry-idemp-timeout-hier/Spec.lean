namespace Autoprize

def PProxyRetryIdemp8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyRetryIdemp8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyRetryIdemp8ChildBudget parent elapsed cap ≤ cap

end Autoprize
