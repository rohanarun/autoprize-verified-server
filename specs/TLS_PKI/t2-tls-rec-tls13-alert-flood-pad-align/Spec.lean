namespace Autoprize

def PTls13AlertFlood2Padded (n : Nat) : Nat := ((n + 4 - 1) / 4) * 4

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13AlertFlood2Padded n ∧ PTls13AlertFlood2Padded n < n + 4

end Autoprize
