namespace Autoprize

def PTls13RecCtHide3Padded (n : Nat) : Nat := ((n + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ n : Nat, PTls13RecCtHide3Padded n % 1 = 0

end Autoprize
