namespace Autoprize

def PProxyTimeoutHier8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyTimeoutHier8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyTimeoutHier8ChildBudget parent elapsed cap ≤ cap

end Autoprize
