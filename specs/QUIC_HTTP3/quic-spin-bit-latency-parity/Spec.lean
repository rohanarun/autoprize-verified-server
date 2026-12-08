namespace Autoprize

structure SpinState where
  clientSpin : Bool
  serverSpin : Bool
  cycles     : Nat
  awaitEcho  : Bool
  deriving DecidableEq

inductive Step : SpinState -> SpinState -> Prop where
  | serverEcho (s : SpinState) :
      s.awaitEcho = false ->
      Step s { s with serverSpin := s.clientSpin, awaitEcho := true }
  | clientFlip (s : SpinState) :
      s.awaitEcho = true ->
      Step s { clientSpin := !s.serverSpin, serverSpin := s.serverSpin, cycles := s.cycles + 1, awaitEcho := false }

inductive Reachable : SpinState -> Prop where
  | base : Reachable { clientSpin := false, serverSpin := false, cycles := 0, awaitEcho := false }
  | step {s s' : SpinState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    s.clientSpin = decide (s.cycles % 2 = 1) ∧
    (s.awaitEcho = true -> s.serverSpin = s.clientSpin)

end Autoprize
