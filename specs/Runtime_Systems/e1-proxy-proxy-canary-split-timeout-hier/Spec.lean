namespace Autoprize

def PProxyCanarySplit8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyCanarySplit8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyCanarySplit8ChildBudget parent elapsed cap ≤ cap

end Autoprize
