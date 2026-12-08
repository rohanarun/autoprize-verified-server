namespace Autoprize

structure State where
  deque     : List Nat
  completed : List Nat
  spawned   : Nat

def initState : State :=
  { deque := [], completed := [], spawned := 0 }

inductive Step : State -> State -> Prop where
  | pushLocal (s : State) (tid : Nat) :
      Step s { deque := s.deque ++ [tid], completed := s.completed, spawned := s.spawned + 1 }
  | popLocal (s : State) (init : List Nat) (tid : Nat)
      (hBack : s.deque = init ++ [tid]) :
      Step s { deque := init, completed := tid :: s.completed, spawned := s.spawned }
  | stealRemote (s : State) (tid : Nat) (rest : List Nat)
      (hFront : s.deque = tid :: rest) :
      Step s { deque := rest, completed := tid :: s.completed, spawned := s.spawned }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s -> s.deque.length + s.completed.length = s.spawned

end Autoprize
