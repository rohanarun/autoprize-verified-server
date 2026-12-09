namespace Autoprize

def PTls13EarlyExporter2Padded (n : Nat) : Nat := ((n + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13EarlyExporter2Padded n ∧ PTls13EarlyExporter2Padded n < n + 16

end Autoprize
