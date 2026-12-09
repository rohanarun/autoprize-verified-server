namespace Autoprize

def PSecp384r1Mlkem10243NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PSecp384r1Mlkem10243NoiseSum e1 e2 ≤ 2 * bound ∧ PSecp384r1Mlkem10243NoiseSum e1 e2 * 4 ≤ 2 * 4 * bound

end Autoprize
