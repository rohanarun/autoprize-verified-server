namespace Autoprize

def PK2VmmFsFsQuotaBlocks1AlignUp (a : Nat) : Nat := ((a + 65536 - 1) / 65536) * 65536

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsFsQuotaBlocks1AlignUp a ∧ PK2VmmFsFsQuotaBlocks1AlignUp a % 65536 = 0

end Autoprize
