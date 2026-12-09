namespace Autoprize

def PTls13ZeroCopyRing2Padded (n : Nat) : Nat := ((n + 128 - 1) / 128) * 128

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13ZeroCopyRing2Padded n ∧ PTls13ZeroCopyRing2Padded n < n + 128

end Autoprize
