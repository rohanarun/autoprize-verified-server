namespace Autoprize

def PEcmp5tupleHash7OrderKey (epoch seq : Nat) : Nat := epoch * (65) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 64 →
    PEcmp5tupleHash7OrderKey e1 s1 < PEcmp5tupleHash7OrderKey e2 s2

end Autoprize
