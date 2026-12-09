namespace Autoprize

def PWsRfc6455Mask8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PWsRfc6455Mask8ChildBudget parent elapsed cap ≤ parent ∧
    PWsRfc6455Mask8ChildBudget parent elapsed cap ≤ cap

end Autoprize
