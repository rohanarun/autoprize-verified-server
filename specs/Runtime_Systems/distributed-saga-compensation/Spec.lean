namespace Autoprize

inductive Phase where
  | forward
  | rollingBack
  | done
  | aborted
  deriving DecidableEq

structure State where
  phase       : Phase
  completed   : List Nat   -- stack (most recent first)
  compensated : List Nat

def initState : State :=
  { phase := .forward, completed := [], compensated := [] }

inductive Step : State -> State -> Prop where
  | execStep (s : State) (stepId : Nat)
      (hFwd : s.phase = .forward) :
      Step s { s with completed := stepId :: s.completed }
  | finishSaga (s : State)
      (hFwd : s.phase = .forward) :
      Step s { s with phase := .done }
  | failStep (s : State)
      (hFwd : s.phase = .forward) :
      Step s { s with phase := .rollingBack }
  | compensateOne (s : State) (stepId : Nat) (rest : List Nat)
      (hRB : s.phase = .rollingBack)
      (hTop : s.completed = stepId :: rest) :
      Step s { s with completed := rest, compensated := stepId :: s.compensated }
  | finishAbort (s : State)
      (hRB : s.phase = .rollingBack)
      (hEmpty : s.completed = []) :
      Step s { s with phase := .aborted }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.phase = .aborted -> s.completed = []) ∧
    (s.phase = .forward ∨ s.phase = .done -> s.compensated = [])

end Autoprize
