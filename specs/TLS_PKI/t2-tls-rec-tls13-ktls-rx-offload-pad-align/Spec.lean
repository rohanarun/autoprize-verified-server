namespace Autoprize

def PTls13KtlsRxOffload2Padded (n : Nat) : Nat := ((n + 64 - 1) / 64) * 64

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13KtlsRxOffload2Padded n ∧ PTls13KtlsRxOffload2Padded n < n + 64

end Autoprize
