namespace Autoprize

def PTls13MtlsClientauth8ChildBudget (parent elapsed cap : Nat) : Nat :=
  min (parent - elapsed) cap

def Statement : Prop :=
  ∀ parent elapsed cap : Nat,
    PTls13MtlsClientauth8ChildBudget parent elapsed cap ≤ parent ∧
    PTls13MtlsClientauth8ChildBudget parent elapsed cap ≤ cap

end Autoprize
