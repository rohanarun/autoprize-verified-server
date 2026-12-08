namespace Autoprize

def Statement : Prop :=
  ∀ M a b : Nat,
    0 < M →
    a % M = b % M →
    a < b + M →
    b < a + M →
    a = b

end Autoprize