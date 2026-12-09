namespace Autoprize

def PTls13RekeyAeadLim2Padded (n : Nat) : Nat := ((n + 256 - 1) / 256) * 256

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13RekeyAeadLim2Padded n ∧ PTls13RekeyAeadLim2Padded n < n + 256

end Autoprize
