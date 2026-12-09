namespace Autoprize

def PProxyGrpcTrailers8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PProxyGrpcTrailers8ChildBudget parent elapsed cap ≤ parent ∧
    PProxyGrpcTrailers8ChildBudget parent elapsed cap ≤ cap

end Autoprize
