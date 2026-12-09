namespace Autoprize

def PTls13MtlsClientauth7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13MtlsClientauth7UpdateGoaway (PTls13MtlsClientauth7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13MtlsClientauth7UpdateGoaway (PTls13MtlsClientauth7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13MtlsClientauth7UpdateGoaway (PTls13MtlsClientauth7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
