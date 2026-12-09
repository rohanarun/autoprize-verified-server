namespace Autoprize

def PTls13ZeroCopyRing3Padded (n : Nat) : Nat := ((n + 128 - 1) / 128) * 128

def Statement : Prop :=
  ∀ n : Nat, PTls13ZeroCopyRing3Padded n % 128 = 0

end Autoprize
