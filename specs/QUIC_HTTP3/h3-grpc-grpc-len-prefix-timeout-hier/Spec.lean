namespace Autoprize

def PGrpcLenPrefix8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PGrpcLenPrefix8ChildBudget parent elapsed cap ≤ parent ∧
    PGrpcLenPrefix8ChildBudget parent elapsed cap ≤ cap

end Autoprize
