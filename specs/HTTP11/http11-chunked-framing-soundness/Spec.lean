namespace Autoprize

inductive ChunkPhase where
  | readSize | readData | done
  deriving DecidableEq

structure ChunkState where
  phase      : ChunkPhase
  rem        : Nat
  decodedLen : Nat
  chunkSizes : List Nat
  deriving DecidableEq

inductive Step : ChunkState -> ChunkState -> Prop where
  | startChunk (s : ChunkState) (n : Nat) :
      s.phase = .readSize -> n > 0 ->
      Step s { s with phase := .readData, rem := n, chunkSizes := n :: s.chunkSizes }
  | finishZero (s : ChunkState) :
      s.phase = .readSize ->
      Step s { s with phase := .done, rem := 0 }
  | consumeBytes (s : ChunkState) (k : Nat) :
      s.phase = .readData -> 0 < k -> k ≤ s.rem ->
      Step s { s with
        phase := if k = s.rem then .readSize else .readData
        rem := s.rem - k
        decodedLen := s.decodedLen + k }

inductive Reachable : ChunkState -> Prop where
  | base : Reachable { phase := .readSize, rem := 0, decodedLen := 0, chunkSizes := [] }
  | step {s s' : ChunkState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.decodedLen + s.rem = s.chunkSizes.sum ∧
    (s.phase = .done -> s.rem = 0 ∧ s.decodedLen = s.chunkSizes.sum) ∧
    (s.phase = .done -> ∀ s', ¬ Step s s')

end Autoprize
