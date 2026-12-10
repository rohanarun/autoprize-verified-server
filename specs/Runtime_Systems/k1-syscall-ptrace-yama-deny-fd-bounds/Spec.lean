namespace Autoprize

def PK1SyscallPtraceYamaDeny5Lookup (fd : Nat) : Option Nat := if fd < 16 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallPtraceYamaDeny5Lookup fd = some v → v < 16 ∧ v = fd

end Autoprize
