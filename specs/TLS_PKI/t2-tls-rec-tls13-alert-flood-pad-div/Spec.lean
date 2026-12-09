namespace Autoprize

def PTls13AlertFlood3Padded (n : Nat) : Nat := ((n + 4 - 1) / 4) * 4

def Statement : Prop :=
  ∀ n : Nat, PTls13AlertFlood3Padded n % 4 = 0

end Autoprize
