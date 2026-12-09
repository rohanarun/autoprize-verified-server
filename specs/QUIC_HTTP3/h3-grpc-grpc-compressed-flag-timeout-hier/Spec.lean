namespace Autoprize

def PGrpcCompressedFlag8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PGrpcCompressedFlag8ChildBudget parent elapsed cap ≤ parent ∧
    PGrpcCompressedFlag8ChildBudget parent elapsed cap ≤ cap

end Autoprize
