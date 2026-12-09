namespace Autoprize

def PX25519Sntrup7613NoiseSum (e1 e2 : Nat) : Nat := e1 + e2

def Statement : Prop :=
  ∀ e1 e2 bound : Nat, e1 ≤ bound → e2 ≤ bound →
    PX25519Sntrup7613NoiseSum e1 e2 ≤ 2 * bound ∧ PX25519Sntrup7613NoiseSum e1 e2 * 3 ≤ 2 * 3 * bound

end Autoprize
