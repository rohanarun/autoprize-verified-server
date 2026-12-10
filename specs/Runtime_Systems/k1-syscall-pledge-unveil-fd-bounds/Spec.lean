namespace Autoprize

def PK1SyscallPledgeUnveil5Lookup (fd : Nat) : Option Nat := if fd < 32 then some fd else none

def Statement : Prop :=
  ∀ fd v : Nat, PK1SyscallPledgeUnveil5Lookup fd = some v → v < 32 ∧ v = fd

end Autoprize
