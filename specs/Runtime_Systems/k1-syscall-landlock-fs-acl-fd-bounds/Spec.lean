namespace Autoprize

def PK1SyscallLandlockFsAcl5Lookup (fd : Nat) : Option Nat := if fd < 32 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallLandlockFsAcl5Lookup fd = some v → v < 32 ∧ v = fd

end Autoprize
