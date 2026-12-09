namespace Autoprize

def PProxyHedgeCap8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyHedgeCap8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyHedgeCap8ChildBudget parent elapsed cap ≤ cap

end Autoprize
