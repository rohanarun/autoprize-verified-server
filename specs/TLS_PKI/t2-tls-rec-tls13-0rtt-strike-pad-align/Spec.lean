namespace Autoprize

def PTls130rttStrike2Padded (n : Nat) : Nat := ((n + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls130rttStrike2Padded n ∧ PTls130rttStrike2Padded n < n + 16

end Autoprize
