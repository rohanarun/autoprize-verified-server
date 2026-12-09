namespace Autoprize

def PProxyIdleReap8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyIdleReap8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyIdleReap8ChildBudget parent elapsed cap ≤ cap

end Autoprize
