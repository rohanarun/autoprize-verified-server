namespace Autoprize

def PK1SyscallUserNsUidMap3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 65536 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 65536 → PK1SyscallUserNsUidMap3Charge used delta ≤ 65536 ∧ used ≤ PK1SyscallUserNsUidMap3Charge used delta

end Autoprize
