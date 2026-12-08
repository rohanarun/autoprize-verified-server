namespace Autoprize

structure ChunkNonce where
  streamId : Nat
  index : Nat
  isFinal : Bool
deriving DecidableEq

def mkChunkNonce (streamId n i : Nat) : ChunkNonce :=
  { streamId := streamId, index := i, isFinal := (i + 1 == n) }

def Statement : Prop :=
  ∀ (streamId n i j : Nat),
    (i < n → j < n → mkChunkNonce streamId n i = mkChunkNonce streamId n j → i = j) ∧
    (∀ k : Nat, 1 ≤ k → k < n →
      mkChunkNonce streamId n (k - 1) ≠ mkChunkNonce streamId k (k - 1))

end Autoprize