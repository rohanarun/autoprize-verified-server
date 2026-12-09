namespace Autoprize

def PTls13ResumptionSecret8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PTls13ResumptionSecret8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PTls13ResumptionSecret8RatchetGen n g = g + n

end Autoprize
