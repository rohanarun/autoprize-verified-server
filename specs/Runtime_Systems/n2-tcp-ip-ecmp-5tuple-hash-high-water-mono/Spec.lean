namespace Autoprize

def PEcmp5tupleHash1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PEcmp5tupleHash1Advance (PEcmp5tupleHash1Advance h s1) s2 ∧
    s1 ≤ PEcmp5tupleHash1Advance (PEcmp5tupleHash1Advance h s1) s2 ∧
    s2 ≤ PEcmp5tupleHash1Advance (PEcmp5tupleHash1Advance h s1) s2

end Autoprize
