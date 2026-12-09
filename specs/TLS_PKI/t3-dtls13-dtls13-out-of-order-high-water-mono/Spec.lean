namespace Autoprize

def PDtls13OutOfOrder1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13OutOfOrder1Advance (PDtls13OutOfOrder1Advance h s1) s2 ∧
    s1 ≤ PDtls13OutOfOrder1Advance (PDtls13OutOfOrder1Advance h s1) s2 ∧
    s2 ≤ PDtls13OutOfOrder1Advance (PDtls13OutOfOrder1Advance h s1) s2

end Autoprize
