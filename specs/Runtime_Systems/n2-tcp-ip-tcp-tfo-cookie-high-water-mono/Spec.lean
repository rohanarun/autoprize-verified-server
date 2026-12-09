namespace Autoprize

def PTcpTfoCookie1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PTcpTfoCookie1Advance (PTcpTfoCookie1Advance h s1) s2 ∧
    s1 ≤ PTcpTfoCookie1Advance (PTcpTfoCookie1Advance h s1) s2 ∧
    s2 ≤ PTcpTfoCookie1Advance (PTcpTfoCookie1Advance h s1) s2

end Autoprize
