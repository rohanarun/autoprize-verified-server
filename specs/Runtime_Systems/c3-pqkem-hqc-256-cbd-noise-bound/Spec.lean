namespace Autoprize

def PHqc2563NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PHqc2563NoiseSum e1 e2 ≤ 2 * bound ∧ PHqc2563NoiseSum e1 e2 * 4 ≤ 2 * 4 * bound

end Autoprize
