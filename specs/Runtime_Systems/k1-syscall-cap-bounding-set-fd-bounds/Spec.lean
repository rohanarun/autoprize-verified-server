namespace Autoprize

def PK1SyscallCapBoundingSet5Lookup (fd : Nat) : Option Nat := if fd < 41 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallCapBoundingSet5Lookup fd = some v → v < 41 ∧ v = fd

end Autoprize
