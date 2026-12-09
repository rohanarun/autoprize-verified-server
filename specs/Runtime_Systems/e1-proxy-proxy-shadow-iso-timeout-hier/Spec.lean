namespace Autoprize

def PProxyShadowIso8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyShadowIso8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyShadowIso8ChildBudget parent elapsed cap ≤ cap

end Autoprize
