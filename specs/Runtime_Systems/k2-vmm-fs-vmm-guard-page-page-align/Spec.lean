namespace Autoprize

def PK2VmmFsVmmGuardPage1AlignUp (a : Nat) : Nat := ((a + 4096 - 1) / 4096) * 4096

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsVmmGuardPage1AlignUp a ∧ PK2VmmFsVmmGuardPage1AlignUp a % 4096 = 0

end Autoprize
