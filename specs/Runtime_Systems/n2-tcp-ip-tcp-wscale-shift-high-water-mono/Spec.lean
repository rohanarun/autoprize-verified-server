namespace Autoprize

def PTcpWscaleShift1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpWscaleShift1Advance (PTcpWscaleShift1Advance h s1) s2 ∧
    s1 ≤ PTcpWscaleShift1Advance (PTcpWscaleShift1Advance h s1) s2 ∧
    s2 ≤ PTcpWscaleShift1Advance (PTcpWscaleShift1Advance h s1) s2

end Autoprize
