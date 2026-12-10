namespace Autoprize

def PK1SyscallCgroupCpuQuota3Charge (used delta : Nat) : Nat :=
  if used + delta ≤ 100000 then used + delta else used

def Statement : Prop :=
  ∀ used delta : Nat, used ≤ 100000 → PK1SyscallCgroupCpuQuota3Charge used delta ≤ 100000 ∧ used ≤ PK1SyscallCgroupCpuQuota3Charge used delta

end Autoprize
