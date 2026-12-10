namespace Autoprize

def PK1SyscallNetNsVethIso5Lookup (fd : Nat) : Option Nat := if fd < 256 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallNetNsVethIso5Lookup fd = some v → v < 256 ∧ v = fd

end Autoprize
