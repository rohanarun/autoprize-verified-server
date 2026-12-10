namespace Autoprize

def PD1CodecDnsPunycode4B64Len (n : Nat) : Nat := ((n + 2) / 3) * 4

def Statement : Prop :=
  ∀ n : Nat, PD1CodecDnsPunycode4B64Len n % 4 = 0 ∧ n ≤ PD1CodecDnsPunycode4B64Len n

end Autoprize
