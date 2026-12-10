namespace Autoprize

def PK1SyscallSeccompAllowlist5Lookup (fd : Nat) : Option Nat := if fd < 64 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallSeccompAllowlist5Lookup fd = some v → v < 64 ∧ v = fd

end Autoprize
