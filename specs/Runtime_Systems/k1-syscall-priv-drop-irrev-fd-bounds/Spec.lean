namespace Autoprize

def PK1SyscallPrivDropIrrev5Lookup (fd : Nat) : Option Nat := if fd < 1000 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallPrivDropIrrev5Lookup fd = some v → v < 1000 ∧ v = fd

end Autoprize
