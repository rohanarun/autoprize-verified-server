namespace Autoprize

def PDtls13SeqnoReconstruct1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13SeqnoReconstruct1Advance (PDtls13SeqnoReconstruct1Advance h s1) s2 ∧
    s1 ≤ PDtls13SeqnoReconstruct1Advance (PDtls13SeqnoReconstruct1Advance h s1) s2 ∧
    s2 ≤ PDtls13SeqnoReconstruct1Advance (PDtls13SeqnoReconstruct1Advance h s1) s2

end Autoprize
