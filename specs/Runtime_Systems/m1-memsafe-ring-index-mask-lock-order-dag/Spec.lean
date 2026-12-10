namespace Autoprize

def PM1MemsafeRingIndexMask5CanAcquire (heldRank nextRank : Nat) : Bool := decide (heldRank < nextRank)

def Statement : Prop :=
  ∀ r1 r2 : Nat, PM1MemsafeRingIndexMask5CanAcquire r1 r2 = true → PM1MemsafeRingIndexMask5CanAcquire r2 r1 = false

end Autoprize
