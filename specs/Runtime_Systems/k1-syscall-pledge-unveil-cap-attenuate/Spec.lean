namespace Autoprize

def PK1SyscallPledgeUnveil1Drop (cur mask : Nat) : Nat := cur &&& mask

def Statement : Prop :=
  ∀ cur mask : Nat, PK1SyscallPledgeUnveil1Drop cur mask ≤ cur ∧ PK1SyscallPledgeUnveil1Drop cur mask ≤ mask

end Autoprize
