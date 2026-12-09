namespace Autoprize

def PProxyConnPoolCap8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyConnPoolCap8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyConnPoolCap8ChildBudget parent elapsed cap ≤ cap

end Autoprize
