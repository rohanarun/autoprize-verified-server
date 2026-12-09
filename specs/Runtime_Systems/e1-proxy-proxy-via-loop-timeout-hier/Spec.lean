namespace Autoprize

def PProxyViaLoop8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyViaLoop8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyViaLoop8ChildBudget parent elapsed cap ≤ cap

end Autoprize
