namespace Autoprize

def PM1MemsafeZeroOnDrop5CanAcquire (heldRank nextRank : Nat) : Bool := decide (heldRank < nextRank)

def Statement : Prop :=
  ∀ r1 r2 : Nat, PM1MemsafeZeroOnDrop5CanAcquire r1 r2 = true → PM1MemsafeZeroOnDrop5CanAcquire r2 r1 = false

end Autoprize
