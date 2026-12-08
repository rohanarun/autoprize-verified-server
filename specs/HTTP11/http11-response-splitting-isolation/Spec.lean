namespace Autoprize

structure PipeState where
  received : List Nat
  pending  : List Nat
  emitted  : List Nat
  deriving DecidableEq

inductive Step : PipeState -> PipeState -> Prop where
  | enqueue (s : PipeState) (reqId : Nat) :
      Step s { received := s.received ++ [reqId], pending := s.pending ++ [reqId], emitted := s.emitted }
  | respond (s : PipeState) (reqId : Nat) (rest : List Nat) :
      s.pending = reqId :: rest ->
      Step s { received := s.received, pending := rest, emitted := s.emitted ++ [reqId] }

inductive Reachable : PipeState -> Prop where
  | base : Reachable { received := [], pending := [], emitted := [] }
  | step {s s' : PipeState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.emitted ++ s.pending = s.received ∧
    s.emitted.length ≤ s.received.length

end Autoprize
