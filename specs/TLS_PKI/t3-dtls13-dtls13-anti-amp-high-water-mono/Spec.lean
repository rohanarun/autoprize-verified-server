namespace Autoprize

def PDtls13AntiAmp1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PDtls13AntiAmp1Advance (PDtls13AntiAmp1Advance h s1) s2 ∧
    s1 ≤ PDtls13AntiAmp1Advance (PDtls13AntiAmp1Advance h s1) s2 ∧
    s2 ≤ PDtls13AntiAmp1Advance (PDtls13AntiAmp1Advance h s1) s2

end Autoprize
