namespace Autoprize

def PFrodokem9763NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PFrodokem9763NoiseSum e1 e2 ≤ 2 * bound ∧ PFrodokem9763NoiseSum e1 e2 * 10 ≤ 2 * 10 * bound

end Autoprize
