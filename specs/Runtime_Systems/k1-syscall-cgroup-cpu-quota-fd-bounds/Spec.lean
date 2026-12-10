namespace Autoprize

def PK1SyscallCgroupCpuQuota5Lookup (fd : Nat) : Option Nat := if fd < 100000 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallCgroupCpuQuota5Lookup fd = some v → v < 100000 ∧ v = fd

end Autoprize
