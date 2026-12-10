namespace Autoprize

def PZ1ClosureFullObsAudit5Observe (pubInput secretKey : Nat) : Nat :=
  (pubInput * 3 + 1) + (secretKey - secretKey)

def Statement : Prop :=
  ∀ p k1 k2 : Nat, PZ1ClosureFullObsAudit5Observe p k1 = PZ1ClosureFullObsAudit5Observe p k2

end Autoprize
