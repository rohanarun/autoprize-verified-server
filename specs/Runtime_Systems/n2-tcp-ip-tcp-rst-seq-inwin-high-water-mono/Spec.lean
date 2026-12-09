namespace Autoprize

def PTcpRstSeqInwin1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpRstSeqInwin1Advance (PTcpRstSeqInwin1Advance h s1) s2 ∧
    s1 ≤ PTcpRstSeqInwin1Advance (PTcpRstSeqInwin1Advance h s1) s2 ∧
    s2 ≤ PTcpRstSeqInwin1Advance (PTcpRstSeqInwin1Advance h s1) s2

end Autoprize
