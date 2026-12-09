namespace Autoprize

def PMlsEpochSecret8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PMlsEpochSecret8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PMlsEpochSecret8RatchetGen n g = g + n

end Autoprize
