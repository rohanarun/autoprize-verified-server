namespace Autoprize

def PProxyCbTriState8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyCbTriState8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyCbTriState8ChildBudget parent elapsed cap ≤ cap

end Autoprize
