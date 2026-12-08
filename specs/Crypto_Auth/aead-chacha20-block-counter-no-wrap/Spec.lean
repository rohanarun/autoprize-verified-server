namespace Autoprize

def maxPlaintextBytes : Nat := (2 ^ 32 - 2) * 64

def numBlocks (n : Nat) : Nat :=
  (n + 63) / 64

def blockCounter (i : Nat) : Nat :=
  1 + i

def Statement : Prop :=
  ∀ n i : Nat,
    n ≤ maxPlaintextBytes →
    i < numBlocks n →
    0 < blockCounter i ∧
    blockCounter i < 2 ^ 32 ∧
    blockCounter i % (2 ^ 32) = blockCounter i ∧
    blockCounter i % (2 ^ 32) ≠ 0

end Autoprize