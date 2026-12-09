namespace Autoprize

def PTls13SigAlgCert7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PTls13SigAlgCert7UpdateGoaway (PTls13SigAlgCert7UpdateGoaway c p1) p2 ≤ c ∧
    PTls13SigAlgCert7UpdateGoaway (PTls13SigAlgCert7UpdateGoaway c p1) p2 ≤ p1 ∧
    PTls13SigAlgCert7UpdateGoaway (PTls13SigAlgCert7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
