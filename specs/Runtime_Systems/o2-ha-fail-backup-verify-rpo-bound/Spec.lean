namespace Autoprize

def PO2HaFailBackupVerify5WriteOk (primary replica maxLag : Nat) : Bool :=
  decide (primary - replica ≤ maxLag)

def Statement : Prop :=
  ∀ p r m : Nat, PO2HaFailBackupVerify5WriteOk p r m = true → p ≤ r + m

end Autoprize
