namespace Autoprize

def PProxyXffTrust8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyXffTrust8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyXffTrust8ChildBudget parent elapsed cap ≤ cap

end Autoprize
