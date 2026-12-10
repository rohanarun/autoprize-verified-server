namespace Autoprize

def PD1CodecUtf8Surrogate4B64Len (n : Nat) : Nat := ((n + 2) / 3) * 4

def Statement : Prop :=
  ∀ n : Nat, PD1CodecUtf8Surrogate4B64Len n % 4 = 0 ∧ n ≤ PD1CodecUtf8Surrogate4B64Len n

end Autoprize
