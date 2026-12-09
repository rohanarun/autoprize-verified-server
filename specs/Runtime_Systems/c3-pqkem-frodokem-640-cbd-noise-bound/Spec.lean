namespace Autoprize

def PFrodokem6403NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PFrodokem6403NoiseSum e1 e2 ≤ 2 * bound ∧ PFrodokem6403NoiseSum e1 e2 * 8 ≤ 2 * 8 * bound

end Autoprize
