namespace Autoprize

def PTls13EofCloseNotify3Padded (n : Nat) : Nat := ((n + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ n : Nat, PTls13EofCloseNotify3Padded n % 1 = 0

end Autoprize
