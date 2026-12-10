namespace Autoprize

def PK2VmmFsFsPathNormAbs1AlignUp (a : Nat) : Nat := ((a + 256 - 1) / 256) * 256

def Statement : Prop :=
  ∀ a : Nat, a ≤ PK2VmmFsFsPathNormAbs1AlignUp a ∧ PK2VmmFsFsPathNormAbs1AlignUp a % 256 = 0

end Autoprize
