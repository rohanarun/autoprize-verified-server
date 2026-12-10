namespace Autoprize

def PK1SyscallNoNewPrivs5Lookup (fd : Nat) : Option Nat := if fd < 16 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallNoNewPrivs5Lookup fd = some v → v < 16 ∧ v = fd

end Autoprize
