namespace Autoprize

def PK2VmmFsFsInodeNlink1AlignUp (a : Nat) : Nat := ((a + 1024 - 1) / 1024) * 1024

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsFsInodeNlink1AlignUp a ∧ PK2VmmFsFsInodeNlink1AlignUp a % 1024 = 0

end Autoprize
