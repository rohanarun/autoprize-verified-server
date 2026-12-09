namespace Autoprize

def PGrpcStatusCodeMap8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PGrpcStatusCodeMap8ChildBudget parent elapsed cap ≤ parent ∧
    PGrpcStatusCodeMap8ChildBudget parent elapsed cap ≤ cap

end Autoprize
