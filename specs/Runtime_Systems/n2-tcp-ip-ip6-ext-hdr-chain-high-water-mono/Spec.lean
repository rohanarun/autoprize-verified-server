namespace Autoprize

def PIp6ExtHdrChain1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PIp6ExtHdrChain1Advance (PIp6ExtHdrChain1Advance h s1) s2 ∧
    s1 ≤ PIp6ExtHdrChain1Advance (PIp6ExtHdrChain1Advance h s1) s2 ∧
    s2 ≤ PIp6ExtHdrChain1Advance (PIp6ExtHdrChain1Advance h s1) s2

end Autoprize
