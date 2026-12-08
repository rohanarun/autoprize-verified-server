namespace Autoprize

structure BucketState where
  queued   : Nat
  admitted : Nat
  drained  : Nat
  deriving DecidableEq

inductive Step (cap rate : Nat) : BucketState -> BucketState -> Prop where
  | enqueue (s : BucketState) (n : Nat) :
      s.queued + n ≤ cap ->
      Step cap rate s { queued := s.queued + n, admitted := s.admitted + n, drained := s.drained }
  | drainTick (s : BucketState) :
      Step cap rate s {
        queued := s.queued - min s.queued rate
        admitted := s.admitted
        drained := s.drained + min s.queued rate }

inductive Reachable (cap rate : Nat) : BucketState -> Prop where
  | base : Reachable cap rate { queued := 0, admitted := 0, drained := 0 }
  | step {s s' : BucketState} : Reachable cap rate s -> Step cap rate s s' -> Reachable cap rate s'

def Statement : Prop :=
  ∀ cap rate s, Reachable cap rate s ->
    s.queued ≤ cap ∧
    s.admitted = s.queued + s.drained

end Autoprize
