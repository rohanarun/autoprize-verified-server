namespace Autoprize

def PJwtCekDerive8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PJwtCekDerive8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PJwtCekDerive8RatchetGen n g = g + n

end Autoprize
