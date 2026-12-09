namespace Autoprize

def PTcpFinClose1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpFinClose1Advance (PTcpFinClose1Advance h s1) s2 ∧
    s1 ≤ PTcpFinClose1Advance (PTcpFinClose1Advance h s1) s2 ∧
    s2 ≤ PTcpFinClose1Advance (PTcpFinClose1Advance h s1) s2

end Autoprize
