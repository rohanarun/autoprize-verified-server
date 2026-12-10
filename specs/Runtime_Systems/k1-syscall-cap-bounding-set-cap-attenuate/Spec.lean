namespace Autoprize

def PK1SyscallCapBoundingSet1Drop (cur mask : Nat) : Nat := cur &&& mask

def Statement : Prop :=
  ∀ cur mask : Nat, PK1SyscallCapBoundingSet1Drop cur mask ≤ cur ∧ PK1SyscallCapBoundingSet1Drop cur mask ≤ mask

end Autoprize
