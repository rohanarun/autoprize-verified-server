namespace Autoprize

def PProxyCbProbeCap8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyCbProbeCap8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyCbProbeCap8ChildBudget parent elapsed cap ≤ cap

end Autoprize
