namespace Autoprize

structure State where
  committed : List Nat
  outbox    : List Nat
  acked     : List Nat

def initState : State :=
  { committed := [], outbox := [], acked := [] }

inductive Step : State -> State -> Prop where
  | txCommit (s : State) (ev : Nat) :
      Step s { committed := ev :: s.committed, outbox := ev :: s.outbox, acked := s.acked }
  | relayAck (s : State) (ev : Nat) (pre post : List Nat)
      (hSplit : s.outbox = pre ++ ev :: post) :
      Step s { committed := s.committed, outbox := pre ++ post, acked := ev :: s.acked }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    ∀ ev ∈ s.committed, ev ∈ s.outbox ∨ ev ∈ s.acked

end Autoprize
