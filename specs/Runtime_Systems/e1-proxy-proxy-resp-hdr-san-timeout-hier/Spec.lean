namespace Autoprize

def PProxyRespHdrSan8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyRespHdrSan8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyRespHdrSan8ChildBudget parent elapsed cap ≤ cap

end Autoprize
