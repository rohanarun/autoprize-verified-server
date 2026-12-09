namespace Autoprize

def PTls13RecFrag3Padded (n : Nat) : Nat := ((n + 256 - 1) / 256) * 256

def Statement : Prop :=
  ∀ n : Nat, PTls13RecFrag3Padded n % 256 = 0

end Autoprize
