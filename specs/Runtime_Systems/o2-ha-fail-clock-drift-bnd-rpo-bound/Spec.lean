namespace Autoprize

def PO2HaFailClockDriftBnd5WriteOk (primary replica maxLag : Nat) : Bool :=
  decide (primary - replica ≤ maxLag)

def Statement : Prop :=
  ∀ p r m : Nat, PO2HaFailClockDriftBnd5WriteOk p r m = true → p ≤ r + m

end Autoprize
