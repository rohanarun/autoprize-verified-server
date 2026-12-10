namespace Autoprize

def PK1SyscallCgroupPidsMax5Lookup (fd : Nat) : Option Nat := if fd < 512 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallCgroupPidsMax5Lookup fd = some v → v < 512 ∧ v = fd

end Autoprize
