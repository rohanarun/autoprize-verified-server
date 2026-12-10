namespace Autoprize

def PK2VmmFsFsSymlinkDepth1AlignUp (a : Nat) : Nat := ((a + 40 - 1) / 40) * 40

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsFsSymlinkDepth1AlignUp a ∧ PK2VmmFsFsSymlinkDepth1AlignUp a % 40 = 0

end Autoprize
