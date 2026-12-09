namespace Autoprize

def PBikeL13NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PBikeL13NoiseSum e1 e2 ≤ 2 * bound ∧ PBikeL13NoiseSum e1 e2 * 2 ≤ 2 * 2 * bound

end Autoprize
