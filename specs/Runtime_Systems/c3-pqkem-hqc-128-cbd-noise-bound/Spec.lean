namespace Autoprize

def PHqc1283NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PHqc1283NoiseSum e1 e2 ≤ 2 * bound ∧ PHqc1283NoiseSum e1 e2 * 2 ≤ 2 * 2 * bound

end Autoprize
