namespace Autoprize

structure PingState where
  nextId  : Nat
  pending : List Nat
  acked   : List Nat
  deriving DecidableEq

inductive Step : PingState -> PingState -> Prop where
  | sendPing (s : PingState) :
      Step s { nextId := s.nextId + 1, pending := s.nextId :: s.pending, acked := s.acked }
  | recvAck (s : PingState) (pid : Nat) :
      pid ∈ s.pending ->
      Step s { nextId := s.nextId, pending := s.pending.erase pid, acked := pid :: s.acked }

inductive Reachable : PingState -> Prop where
  | base : Reachable { nextId := 0, pending := [], acked := [] }
  | step {s s' : PingState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ p ∈ s.pending, p < s.nextId) ∧
    (∀ p ∈ s.acked, p < s.nextId) ∧
    (∀ p, p ∈ s.pending -> p ∉ s.acked) ∧
    s.pending.Nodup ∧
    s.acked.Nodup

end Autoprize
