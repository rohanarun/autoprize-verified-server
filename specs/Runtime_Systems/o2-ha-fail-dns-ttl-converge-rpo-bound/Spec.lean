namespace Autoprize

def PO2HaFailDnsTtlConverge5WriteOk (primary replica maxLag : Nat) : Bool :=
  decide (primary - replica ≤ maxLag)

def Statement : Prop :=
  ∀ p r m : Nat, PO2HaFailDnsTtlConverge5WriteOk p r m = true → p ≤ r + m

end Autoprize
