namespace Autoprize

def PTcpSackMerge1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpSackMerge1Advance (PTcpSackMerge1Advance h s1) s2 ∧
    s1 ≤ PTcpSackMerge1Advance (PTcpSackMerge1Advance h s1) s2 ∧
    s2 ≤ PTcpSackMerge1Advance (PTcpSackMerge1Advance h s1) s2

end Autoprize
