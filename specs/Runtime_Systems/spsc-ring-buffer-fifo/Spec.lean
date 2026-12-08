namespace Autoprize

structure State where
  buf      : List Nat
  enqueued : List Nat
  dequeued : List Nat

def initState : State :=
  { buf := [], enqueued := [], dequeued := [] }

inductive Step (cap : Nat) : State -> State -> Prop where
  | push (s : State) (x : Nat)
      (hRoom : s.buf.length < cap) :
      Step cap s { buf := s.buf ++ [x], enqueued := s.enqueued ++ [x], dequeued := s.dequeued }
  | pop (s : State) (x : Nat) (rest : List Nat)
      (hHead : s.buf = x :: rest) :
      Step cap s { buf := rest, enqueued := s.enqueued, dequeued := s.dequeued ++ [x] }

inductive Reachable (cap : Nat) : State -> Prop where
  | init : Reachable cap initState
  | step {s s' : State} : Reachable cap s -> Step cap s s' -> Reachable cap s'

def Statement : Prop :=
  ∀ (cap : Nat) (s : State), Reachable cap s ->
    s.buf.length ≤ cap ∧
    s.dequeued ++ s.buf = s.enqueued

end Autoprize
