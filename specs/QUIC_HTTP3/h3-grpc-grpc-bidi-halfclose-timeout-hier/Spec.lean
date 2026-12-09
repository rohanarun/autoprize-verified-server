namespace Autoprize

def PGrpcBidiHalfclose8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PGrpcBidiHalfclose8ChildBudget parent elapsed cap ≤ parent ∧
    PGrpcBidiHalfclose8ChildBudget parent elapsed cap ≤ cap

end Autoprize
