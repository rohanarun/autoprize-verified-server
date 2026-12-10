namespace Autoprize

def PK1SyscallCgroupPidsMax1Drop (cur mask : Nat) : Nat := cur &&& mask

def Statement : Prop :=
  ∀ cur mask : Nat, PK1SyscallCgroupPidsMax1Drop cur mask ≤ cur ∧ PK1SyscallCgroupPidsMax1Drop cur mask ≤ mask

end Autoprize
