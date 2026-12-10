namespace Autoprize

def PD1CodecCborIndefClose4B64Len (n : Nat) : Nat := ((n + 2) / 3) * 4

def Statement : Prop :=
  ∀ n : Nat, PD1CodecCborIndefClose4B64Len n % 4 = 0 ∧ n ≤ PD1CodecCborIndefClose4B64Len n

end Autoprize
