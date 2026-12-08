namespace Autoprize

def echPaddedLen (n : Nat) : Nat :=
  32 * ((n + 31) / 32)

def Statement : Prop :=
  ∀ n m : Nat,
    echPaddedLen n % 32 = 0 ∧
    n ≤ echPaddedLen n ∧
    echPaddedLen n < n + 32 ∧
    ((n + 31) / 32 = (m + 31) / 32 → echPaddedLen n = echPaddedLen m)

end Autoprize