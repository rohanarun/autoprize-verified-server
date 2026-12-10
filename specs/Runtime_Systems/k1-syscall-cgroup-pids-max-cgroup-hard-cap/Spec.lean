namespace Autoprize

def PK1SyscallCgroupPidsMax3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 512 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 512 → PK1SyscallCgroupPidsMax3Charge used delta ≤ 512 ∧ used ≤ PK1SyscallCgroupPidsMax3Charge used delta

end Autoprize
