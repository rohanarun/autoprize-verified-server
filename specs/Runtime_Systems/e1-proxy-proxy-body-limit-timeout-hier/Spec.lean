namespace Autoprize

def PProxyBodyLimit8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyBodyLimit8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyBodyLimit8ChildBudget parent elapsed cap ≤ cap

end Autoprize
