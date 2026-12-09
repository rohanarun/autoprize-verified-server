namespace Autoprize

def PDtls13SeqnoReconstruct7OrderKey (epoch seq : Nat) : Nat := epoch * (257) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 256 →
    PDtls13SeqnoReconstruct7OrderKey e1 s1 < PDtls13SeqnoReconstruct7OrderKey e2 s2

end Autoprize
