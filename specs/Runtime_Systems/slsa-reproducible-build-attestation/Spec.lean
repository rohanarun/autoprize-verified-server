namespace Autoprize

structure BuildInput where
  srcHash   : Nat
  lockHash  : Nat
  flagsHash : Nat
  deriving DecidableEq

def buildDigest (H : Nat -> Nat -> Nat) (b : BuildInput) : Nat :=
  H (H b.srcHash b.lockHash) b.flagsHash

def Statement : Prop :=
  ∀ (H : Nat -> Nat -> Nat),
    (∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 -> a1 = a2 ∧ b1 = b2) ->
    ∀ x y : BuildInput, buildDigest H x = buildDigest H y -> x = y

end Autoprize
