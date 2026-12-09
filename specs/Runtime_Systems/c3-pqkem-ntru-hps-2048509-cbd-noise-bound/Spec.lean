namespace Autoprize

def PNtruHps20485093NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PNtruHps20485093NoiseSum e1 e2 ≤ 2 * bound ∧ PNtruHps20485093NoiseSum e1 e2 * 3 ≤ 2 * 3 * bound

end Autoprize
