namespace Autoprize

def PProxyDrain5038ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyDrain5038ChildBudget parent elapsed cap ≤ parent ∧
    PProxyDrain5038ChildBudget parent elapsed cap ≤ cap

end Autoprize
