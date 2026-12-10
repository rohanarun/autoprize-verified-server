namespace Autoprize

def PZ1ClosureFullAuthzWal5Observe (pubInput secretKey : Nat) : Nat :=
  (pubInput * 3 + 1) + (secretKey - secretKey)

def Statement : Prop :=
  ∀ p k1 k2 : Nat, PZ1ClosureFullAuthzWal5Observe p k1 = PZ1ClosureFullAuthzWal5Observe p k2

end Autoprize
