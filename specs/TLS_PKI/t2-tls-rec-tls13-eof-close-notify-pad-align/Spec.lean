namespace Autoprize

def PTls13EofCloseNotify2Padded (n : Nat) : Nat := ((n + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13EofCloseNotify2Padded n ∧ PTls13EofCloseNotify2Padded n < n + 1

end Autoprize
