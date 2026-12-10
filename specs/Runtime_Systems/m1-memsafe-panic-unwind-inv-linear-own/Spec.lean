namespace Autoprize

def PM1MemsafePanicUnwindInv7Move (srcOwners dstOwners : Nat) : Nat × Nat :=
  if srcOwners = 1 then (0, dstOwners + 1) else (srcOwners, dstOwners)

def Statement : Prop :=
  ∀ s d : Nat, (PM1MemsafePanicUnwindInv7Move s d).1 + (PM1MemsafePanicUnwindInv7Move s d).2 = s + d

end Autoprize
