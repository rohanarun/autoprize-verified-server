namespace Autoprize

def PProxyHopStrip8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyHopStrip8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyHopStrip8ChildBudget parent elapsed cap ≤ cap

end Autoprize
