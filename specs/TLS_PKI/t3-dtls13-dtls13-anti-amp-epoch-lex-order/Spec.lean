namespace Autoprize

def PDtls13AntiAmp7OrderKey (epoch seq : Nat) : Nat := epoch * (4) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 3 →
    PDtls13AntiAmp7OrderKey e1 s1 < PDtls13AntiAmp7OrderKey e2 s2

end Autoprize
