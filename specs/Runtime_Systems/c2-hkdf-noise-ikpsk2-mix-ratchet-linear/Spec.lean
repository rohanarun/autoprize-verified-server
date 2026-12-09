namespace Autoprize

def PNoiseIkpsk2Mix8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PNoiseIkpsk2Mix8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PNoiseIkpsk2Mix8RatchetGen n g = g + n

end Autoprize
