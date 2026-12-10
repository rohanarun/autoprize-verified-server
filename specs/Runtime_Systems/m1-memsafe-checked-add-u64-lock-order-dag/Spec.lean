namespace Autoprize

def PM1MemsafeCheckedAddU645CanAcquire (heldRank nextRank : Nat) : Bool := decide (heldRank < nextRank)

def Statement : Prop :=
  ∀ r1 r2 : Nat, PM1MemsafeCheckedAddU645CanAcquire r1 r2 = true → PM1MemsafeCheckedAddU645CanAcquire r2 r1 = false

end Autoprize
