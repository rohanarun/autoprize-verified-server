namespace Autoprize

def PProxyOutlierEject8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyOutlierEject8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyOutlierEject8ChildBudget parent elapsed cap ≤ cap

end Autoprize
