namespace Autoprize

def PIp4FragOverlap1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PIp4FragOverlap1Advance (PIp4FragOverlap1Advance h s1) s2 ∧
    s1 ≤ PIp4FragOverlap1Advance (PIp4FragOverlap1Advance h s1) s2 ∧
    s2 ≤ PIp4FragOverlap1Advance (PIp4FragOverlap1Advance h s1) s2

end Autoprize
