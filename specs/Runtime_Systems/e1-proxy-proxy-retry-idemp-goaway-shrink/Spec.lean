namespace Autoprize

def PProxyRetryIdemp7UpdateGoaway (cur proposed : Nat) : Nat := min cur proposed

def Statement : Prop :=
  ∀ c p1 p2 : Nat,
    PProxyRetryIdemp7UpdateGoaway (PProxyRetryIdemp7UpdateGoaway c p1) p2 ≤ c ∧
    PProxyRetryIdemp7UpdateGoaway (PProxyRetryIdemp7UpdateGoaway c p1) p2 ≤ p1 ∧
    PProxyRetryIdemp7UpdateGoaway (PProxyRetryIdemp7UpdateGoaway c p1) p2 ≤ p2

end Autoprize
