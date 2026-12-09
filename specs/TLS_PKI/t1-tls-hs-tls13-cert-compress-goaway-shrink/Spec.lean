namespace Autoprize

def PTls13CertCompress7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13CertCompress7UpdateGoaway (PTls13CertCompress7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13CertCompress7UpdateGoaway (PTls13CertCompress7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13CertCompress7UpdateGoaway (PTls13CertCompress7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
