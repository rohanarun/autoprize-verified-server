namespace Autoprize

def PTls13RecCtHide2Padded (n : Nat) : Nat := ((n + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13RecCtHide2Padded n ∧ PTls13RecCtHide2Padded n < n + 1

end Autoprize
