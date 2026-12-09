namespace Autoprize

def PTcpSynCookie1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpSynCookie1Advance (PTcpSynCookie1Advance h s1) s2 ∧
    s1 ≤ PTcpSynCookie1Advance (PTcpSynCookie1Advance h s1) s2 ∧
    s2 ≤ PTcpSynCookie1Advance (PTcpSynCookie1Advance h s1) s2

end Autoprize
