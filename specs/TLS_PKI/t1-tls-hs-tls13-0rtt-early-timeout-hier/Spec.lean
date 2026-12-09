namespace Autoprize

def PTls130rttEarly8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PTls130rttEarly8ChildBudget parent elapsed cap ≤ parent ∧
    PTls130rttEarly8ChildBudget parent elapsed cap ≤ cap

end Autoprize
