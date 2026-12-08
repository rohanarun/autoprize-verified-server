namespace Autoprize

def ringSlot (k n : Nat) : Nat :=
  n % (2 ^ k)

def Statement : Prop :=
  ∀ (k n m : Nat),
    ringSlot k n < 2 ^ k ∧
    ringSlot k (n + m * 2 ^ k) = ringSlot k n

end Autoprize