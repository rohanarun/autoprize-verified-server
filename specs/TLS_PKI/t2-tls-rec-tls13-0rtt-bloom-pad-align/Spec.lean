namespace Autoprize

def PTls130rttBloom2Padded (n : Nat) : Nat := ((n + 32 - 1) / 32) * 32

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls130rttBloom2Padded n ∧ PTls130rttBloom2Padded n < n + 32

end Autoprize
