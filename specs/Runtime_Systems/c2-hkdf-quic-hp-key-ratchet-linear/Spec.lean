namespace Autoprize

def PQuicHpKey8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PQuicHpKey8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PQuicHpKey8RatchetGen n g = g + n

end Autoprize
