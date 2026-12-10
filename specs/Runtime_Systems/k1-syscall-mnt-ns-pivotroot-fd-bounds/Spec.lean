namespace Autoprize

def PK1SyscallMntNsPivotroot5Lookup (fd : Nat) : Option Nat := if fd < 256 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallMntNsPivotroot5Lookup fd = some v → v < 256 ∧ v = fd

end Autoprize
