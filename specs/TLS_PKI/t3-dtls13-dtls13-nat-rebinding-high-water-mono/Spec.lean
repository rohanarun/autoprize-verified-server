namespace Autoprize

def PDtls13NatRebinding1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13NatRebinding1Advance (PDtls13NatRebinding1Advance h s1) s2 ∧
    s1 ≤ PDtls13NatRebinding1Advance (PDtls13NatRebinding1Advance h s1) s2 ∧
    s2 ≤ PDtls13NatRebinding1Advance (PDtls13NatRebinding1Advance h s1) s2

end Autoprize
