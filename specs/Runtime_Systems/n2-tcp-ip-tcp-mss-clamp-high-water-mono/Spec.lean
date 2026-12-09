namespace Autoprize

def PTcpMssClamp1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpMssClamp1Advance (PTcpMssClamp1Advance h s1) s2 ∧
    s1 ≤ PTcpMssClamp1Advance (PTcpMssClamp1Advance h s1) s2 ∧
    s2 ≤ PTcpMssClamp1Advance (PTcpMssClamp1Advance h s1) s2

end Autoprize
