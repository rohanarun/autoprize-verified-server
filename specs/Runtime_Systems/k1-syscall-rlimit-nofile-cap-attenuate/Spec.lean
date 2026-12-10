namespace Autoprize

def PK1SyscallRlimitNofile1Drop (cur mask : Nat) : Nat := cur &&& mask

def Statement : Prop :=
  ∀ cur mask : Nat, PK1SyscallRlimitNofile1Drop cur mask ≤ cur ∧ PK1SyscallRlimitNofile1Drop cur mask ≤ mask

end Autoprize
