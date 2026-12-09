namespace Autoprize

def PDtls13PmtuFrag1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13PmtuFrag1Advance (PDtls13PmtuFrag1Advance h s1) s2 ∧
    s1 ≤ PDtls13PmtuFrag1Advance (PDtls13PmtuFrag1Advance h s1) s2 ∧
    s2 ≤ PDtls13PmtuFrag1Advance (PDtls13PmtuFrag1Advance h s1) s2

end Autoprize
