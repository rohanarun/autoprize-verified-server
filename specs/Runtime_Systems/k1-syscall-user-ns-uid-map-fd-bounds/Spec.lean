namespace Autoprize

def PK1SyscallUserNsUidMap5Lookup (fd : Nat) : Option Nat := if fd < 65536 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallUserNsUidMap5Lookup fd = some v → v < 65536 ∧ v = fd

end Autoprize
