namespace Autoprize

def PM1MemsafePtrAlignPow25CanAcquire (heldRank nextRank : Nat) : Bool := decide (heldRank < nextRank)

def Statement : Prop :=
  ∀ r1 r2 : Nat, PM1MemsafePtrAlignPow25CanAcquire r1 r2 = true → PM1MemsafePtrAlignPow25CanAcquire r2 r1 = false

end Autoprize
