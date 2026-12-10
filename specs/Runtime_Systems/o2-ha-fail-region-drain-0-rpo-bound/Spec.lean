namespace Autoprize

def PO2HaFailRegionDrain05WriteOk (primary replica maxLag : Nat) : Bool :=
  decide (primary - replica ≤ maxLag)

def Statement : Prop :=
  ∀ p r m : Nat, PO2HaFailRegionDrain05WriteOk p r m = true → p ≤ r + m

end Autoprize
