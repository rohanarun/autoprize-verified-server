namespace Autoprize

def PK1SyscallOcloexecLeak5Lookup (fd : Nat) : Option Nat := if fd < 1024 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallOcloexecLeak5Lookup fd = some v → v < 1024 ∧ v = fd

end Autoprize
