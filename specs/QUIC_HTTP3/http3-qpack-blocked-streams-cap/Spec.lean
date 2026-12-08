namespace Autoprize

structure QpackBlockState where
  insertCount : Nat
  blocked     : List (Nat × Nat) -- (streamId, requiredInsertCount)
  deriving DecidableEq

inductive Step (maxBlocked : Nat) : QpackBlockState -> QpackBlockState -> Prop where
  | blockStream (s : QpackBlockState) (sid reqIC : Nat) :
      reqIC > s.insertCount ->
      s.blocked.length < maxBlocked ->
      Step maxBlocked s { s with blocked := (sid, reqIC) :: s.blocked }
  | advanceInsert (s : QpackBlockState) (delta : Nat) :
      Step maxBlocked s {
        insertCount := s.insertCount + delta
        blocked := s.blocked.filter (fun p => decide (p.2 > s.insertCount + delta)) }

inductive Reachable (maxBlocked : Nat) : QpackBlockState -> Prop where
  | base : Reachable maxBlocked { insertCount := 0, blocked := [] }
  | step {s s' : QpackBlockState} : Reachable maxBlocked s -> Step maxBlocked s s' -> Reachable maxBlocked s'

def Statement : Prop :=
  ∀ maxBlocked s, Reachable maxBlocked s ->
    s.blocked.length ≤ maxBlocked ∧
    (∀ p ∈ s.blocked, p.2 > s.insertCount)

end Autoprize
