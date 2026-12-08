namespace Autoprize

inductive HttpMethod where
  | get | head | put | delete | post | patch
  deriving DecidableEq

def isIdempotent : HttpMethod -> Bool
  | .get | .head | .put | .delete => true
  | .post | .patch => false

structure RetryState where
  method       : HttpMethod
  attempts     : Nat
  bytesFlushed : Nat
  deriving DecidableEq

inductive Step (maxAttempts : Nat) : RetryState -> RetryState -> Prop where
  | firstSend (s : RetryState) (flushed : Nat) :
      s.attempts = 0 -> 0 < maxAttempts ->
      Step maxAttempts s { s with attempts := 1, bytesFlushed := flushed }
  | retrySend (s : RetryState) (flushed : Nat) :
      0 < s.attempts -> s.attempts < maxAttempts ->
      (isIdempotent s.method = true ∨ s.bytesFlushed = 0) ->
      Step maxAttempts s { s with attempts := s.attempts + 1, bytesFlushed := s.bytesFlushed + flushed }

inductive Reachable (maxAttempts : Nat) (m : HttpMethod) : RetryState -> Prop where
  | base : Reachable maxAttempts m { method := m, attempts := 0, bytesFlushed := 0 }
  | step {s s' : RetryState} : Reachable maxAttempts m s -> Step maxAttempts s s' -> Reachable maxAttempts m s'

def Statement : Prop :=
  ∀ maxAttempts m s, Reachable maxAttempts m s ->
    s.attempts ≤ maxAttempts ∧
    (isIdempotent m = false -> s.attempts > 1 -> s.bytesFlushed = 0 ∨
      ∃ k, k < s.attempts) ∧
    (isIdempotent m = false -> ∀ s', Step maxAttempts s s' -> s.bytesFlushed > 0 -> False)

end Autoprize
