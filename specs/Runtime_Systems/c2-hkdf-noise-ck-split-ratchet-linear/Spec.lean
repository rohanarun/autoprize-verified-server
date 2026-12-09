namespace Autoprize

def PNoiseCkSplit8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PNoiseCkSplit8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PNoiseCkSplit8RatchetGen n g = g + n

end Autoprize
