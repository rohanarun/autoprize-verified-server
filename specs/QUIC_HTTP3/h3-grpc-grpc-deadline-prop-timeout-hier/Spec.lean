namespace Autoprize

def PGrpcDeadlineProp8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PGrpcDeadlineProp8ChildBudget parent elapsed cap ≤ parent ∧
    PGrpcDeadlineProp8ChildBudget parent elapsed cap ≤ cap

end Autoprize
