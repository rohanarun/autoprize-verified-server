namespace Autoprize

def PD1CodecMimeBoundary4B64Len (n : Nat) : Nat := ((n + 2) / 3) * 4

def Statement : Prop :=
  ∀ n : Nat, PD1CodecMimeBoundary4B64Len n % 4 = 0 ∧ n ≤ PD1CodecMimeBoundary4B64Len n

end Autoprize
