namespace Autoprize

def PTls13PostHsAuth8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PTls13PostHsAuth8ChildBudget parent elapsed cap ≤ parent ∧
    PTls13PostHsAuth8ChildBudget parent elapsed cap ≤ cap

end Autoprize
