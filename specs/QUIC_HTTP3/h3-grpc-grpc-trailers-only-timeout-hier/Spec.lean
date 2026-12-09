namespace Autoprize

def PGrpcTrailersOnly8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PGrpcTrailersOnly8ChildBudget parent elapsed cap ≤ parent ∧
    PGrpcTrailersOnly8ChildBudget parent elapsed cap ≤ cap

end Autoprize
