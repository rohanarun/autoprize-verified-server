namespace Autoprize

def PWsFragContinuation7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PWsFragContinuation7UpdateGoaway (PWsFragContinuation7UpdateGoaway c p1) p2 ≤ c ∧
    PWsFragContinuation7UpdateGoaway (PWsFragContinuation7UpdateGoaway c p1) p2 ≤ p1 ∧
    PWsFragContinuation7UpdateGoaway (PWsFragContinuation7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
