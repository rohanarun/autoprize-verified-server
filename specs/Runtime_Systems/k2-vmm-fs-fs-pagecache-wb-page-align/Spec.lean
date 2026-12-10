namespace Autoprize

def PK2VmmFsFsPagecacheWb1AlignUp (a : Nat) : Nat := ((a + 4096 - 1) / 4096) * 4096

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsFsPagecacheWb1AlignUp a ∧ PK2VmmFsFsPagecacheWb1AlignUp a % 4096 = 0

end Autoprize
