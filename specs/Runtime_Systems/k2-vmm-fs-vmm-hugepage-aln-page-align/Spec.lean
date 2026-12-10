namespace Autoprize

def PK2VmmFsVmmHugepageAln1AlignUp (a : Nat) : Nat := ((a + 2097152 - 1) / 2097152) * 2097152

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsVmmHugepageAln1AlignUp a ∧ PK2VmmFsVmmHugepageAln1AlignUp a % 2097152 = 0

end Autoprize
