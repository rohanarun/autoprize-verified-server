namespace Autoprize

def PTcpPawsTs1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpPawsTs1Advance (PTcpPawsTs1Advance h s1) s2 ∧
    s1 ≤ PTcpPawsTs1Advance (PTcpPawsTs1Advance h s1) s2 ∧
    s2 ≤ PTcpPawsTs1Advance (PTcpPawsTs1Advance h s1) s2

end Autoprize
