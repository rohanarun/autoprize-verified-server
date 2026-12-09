namespace Autoprize

def PClassicMceliece3488643NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PClassicMceliece3488643NoiseSum e1 e2 ≤ 2 * bound ∧ PClassicMceliece3488643NoiseSum e1 e2 * 4 ≤ 2 * 4 * bound

end Autoprize
