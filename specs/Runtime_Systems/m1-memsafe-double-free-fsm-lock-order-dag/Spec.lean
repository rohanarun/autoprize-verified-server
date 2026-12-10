namespace Autoprize

def PM1MemsafeDoubleFreeFsm5CanAcquire (heldRank nextRank : Nat) : Bool := decide (heldRank < nextRank)

def Statement : Prop :=
  ∀ r1 r2 : Nat, PM1MemsafeDoubleFreeFsm5CanAcquire r1 r2 = true → PM1MemsafeDoubleFreeFsm5CanAcquire r2 r1 = false

end Autoprize
