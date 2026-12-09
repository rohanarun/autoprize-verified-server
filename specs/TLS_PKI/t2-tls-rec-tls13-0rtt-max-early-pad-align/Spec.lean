namespace Autoprize

def PTls130rttMaxEarly2Padded (n : Nat) : Nat := ((n + 128 - 1) / 128) * 128

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls130rttMaxEarly2Padded n ∧ PTls130rttMaxEarly2Padded n < n + 128

end Autoprize
