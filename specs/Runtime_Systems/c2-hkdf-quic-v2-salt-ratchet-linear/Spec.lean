namespace Autoprize

def PQuicV2Salt8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PQuicV2Salt8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PQuicV2Salt8RatchetGen n g = g + n

end Autoprize
