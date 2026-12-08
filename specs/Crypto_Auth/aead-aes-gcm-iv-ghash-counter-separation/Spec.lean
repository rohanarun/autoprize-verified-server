namespace Autoprize

def maxGcmBytes : Nat := (2 ^ 32 - 2) * 16

def gcmBlocks (n : Nat) : Nat :=
  (n + 15) / 16

def inc32 (c : Nat) : Nat :=
  (c + 1) % (2 ^ 32)

def gctrCounter (i : Nat) : Nat :=
  (2 + i) % (2 ^ 32)

def Statement : Prop :=
  ∀ n i : Nat,
    n ≤ maxGcmBytes →
    i < gcmBlocks n →
    gctrCounter i = 2 + i ∧
    gctrCounter i ≠ 1 ∧
    gctrCounter i ≠ 0

end Autoprize