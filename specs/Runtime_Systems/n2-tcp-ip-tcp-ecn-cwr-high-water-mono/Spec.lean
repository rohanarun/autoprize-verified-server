namespace Autoprize

def PTcpEcnCwr1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpEcnCwr1Advance (PTcpEcnCwr1Advance h s1) s2 ∧
    s1 ≤ PTcpEcnCwr1Advance (PTcpEcnCwr1Advance h s1) s2 ∧
    s2 ≤ PTcpEcnCwr1Advance (PTcpEcnCwr1Advance h s1) s2

end Autoprize
