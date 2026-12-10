namespace Autoprize

def PK1SyscallCopyToUser5Lookup (fd : Nat) : Option Nat := if fd < 4096 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallCopyToUser5Lookup fd = some v → v < 4096 ∧ v = fd

end Autoprize
