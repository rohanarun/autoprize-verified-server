namespace Autoprize

def PK1SyscallEpollFdValid1Drop (cur mask : Nat) : Nat := cur &&& mask

def Statement : Prop :=
  ∀ cur mask : Nat, PK1SyscallEpollFdValid1Drop cur mask ≤ cur ∧ PK1SyscallEpollFdValid1Drop cur mask ≤ mask

end Autoprize
