namespace Autoprize

def PHpkeKeySchedule8RatchetGen : Nat → Nat → Nat
  | 0, g => g
  | n + 1, g => PHpkeKeySchedule8RatchetGen n (g + 1)

def Statement : Prop :=
  ∀ n g : Nat, PHpkeKeySchedule8RatchetGen n g = g + n

end Autoprize
