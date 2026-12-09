namespace Autoprize

def PQuicKeyUpdate8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PQuicKeyUpdate8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PQuicKeyUpdate8RatchetGen n g = g + n

end Autoprize
