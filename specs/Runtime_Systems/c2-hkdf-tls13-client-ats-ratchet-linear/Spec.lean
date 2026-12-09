namespace Autoprize

def PTls13ClientAts8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PTls13ClientAts8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PTls13ClientAts8RatchetGen n g = g + n

end Autoprize
