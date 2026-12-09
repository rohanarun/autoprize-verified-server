namespace Autoprize

def PTls13ExporterEkm7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13ExporterEkm7UpdateGoaway (PTls13ExporterEkm7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13ExporterEkm7UpdateGoaway (PTls13ExporterEkm7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13ExporterEkm7UpdateGoaway (PTls13ExporterEkm7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
