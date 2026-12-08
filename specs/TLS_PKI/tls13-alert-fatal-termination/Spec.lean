namespace Autoprize

structure AlertState where
  terminated  : Bool
  recordsSent : Nat
  fatalCode   : Option Nat
  deriving DecidableEq

inductive Step : AlertState -> AlertState -> Prop where
  | sendApp (s : AlertState) :
      s.terminated = false ->
      Step s { s with recordsSent := s.recordsSent + 1 }
  | sendFatal (s : AlertState) (code : Nat) :
      s.terminated = false ->
      Step s { terminated := true, recordsSent := s.recordsSent, fatalCode := some code }
  | recvFatal (s : AlertState) (code : Nat) :
      s.terminated = false ->
      Step s { terminated := true, recordsSent := s.recordsSent, fatalCode := some code }

inductive Reachable : AlertState -> Prop where
  | base : Reachable { terminated := false, recordsSent := 0, fatalCode := none }
  | step {s s' : AlertState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.terminated = true ↔ s.fatalCode ≠ none) ∧
    (s.terminated = true -> ∀ s', ¬ Step s s')

end Autoprize
