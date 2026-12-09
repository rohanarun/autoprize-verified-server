namespace Autoprize

def PTls130rttBloom3Padded (n : Nat) : Nat := ((n + 32 - 1) / 32) * 32

def Statement : Prop :=
  ∀ n : Nat, PTls130rttBloom3Padded n % 32 = 0

end Autoprize
