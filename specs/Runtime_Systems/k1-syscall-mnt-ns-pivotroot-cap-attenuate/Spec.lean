namespace Autoprize

def PK1SyscallMntNsPivotroot1Drop (cur mask : Nat) : Nat := cur &&& mask

def Statement : Prop :=
  ∀ cur mask : Nat, PK1SyscallMntNsPivotroot1Drop cur mask ≤ cur ∧ PK1SyscallMntNsPivotroot1Drop cur mask ≤ mask

end Autoprize
