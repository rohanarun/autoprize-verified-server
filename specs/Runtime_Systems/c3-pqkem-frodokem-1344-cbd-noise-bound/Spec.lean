namespace Autoprize

def PFrodokem13443NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PFrodokem13443NoiseSum e1 e2 ≤ 2 * bound ∧ PFrodokem13443NoiseSum e1 e2 * 12 ≤ 2 * 12 * bound

end Autoprize
