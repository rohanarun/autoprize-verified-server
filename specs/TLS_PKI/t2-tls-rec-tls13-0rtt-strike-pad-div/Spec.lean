namespace Autoprize

def PTls130rttStrike3Padded (n : Nat) : Nat := ((n + 16 - 1) / 16) * 16

def Statement : Prop :=
  ∀ n : Nat, PTls130rttStrike3Padded n % 16 = 0

end Autoprize
