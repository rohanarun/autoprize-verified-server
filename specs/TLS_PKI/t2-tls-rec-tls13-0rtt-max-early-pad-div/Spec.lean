namespace Autoprize

def PTls130rttMaxEarly3Padded (n : Nat) : Nat := ((n + 128 - 1) / 128) * 128

def Statement : Prop :=
  ∀ n : Nat, PTls130rttMaxEarly3Padded n % 128 = 0

end Autoprize
