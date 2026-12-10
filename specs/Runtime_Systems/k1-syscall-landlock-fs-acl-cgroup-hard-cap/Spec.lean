namespace Autoprize

def PK1SyscallLandlockFsAcl3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 32 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 32 → PK1SyscallLandlockFsAcl3Charge used delta ≤ 32 ∧ used ≤ PK1SyscallLandlockFsAcl3Charge used delta

end Autoprize
