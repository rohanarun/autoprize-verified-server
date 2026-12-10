namespace Autoprize

def PM1MemsafeNullDerefOpt5CanAcquire (heldRank nextRank : Nat) : Bool := decide (heldRank < nextRank)

def Statement : Prop :=
  ∀ r1 r2 : Nat, PM1MemsafeNullDerefOpt5CanAcquire r1 r2 = true → PM1MemsafeNullDerefOpt5CanAcquire r2 r1 = false

end Autoprize
