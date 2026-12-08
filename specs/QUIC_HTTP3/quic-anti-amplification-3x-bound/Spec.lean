namespace Autoprize

structure AmpState where
  validated : Bool
  bytesRecv : Nat
  bytesSent : Nat
  deriving DecidableEq

inductive Step : AmpState -> AmpState -> Prop where
  | recvDatagram (s : AmpState) (n : Nat) :
      Step s { s with bytesRecv := s.bytesRecv + n }
  | sendDatagram (s : AmpState) (n : Nat) :
      (s.validated = false -> s.bytesSent + n ≤ 3 * s.bytesRecv) ->
      Step s { s with bytesSent := s.bytesSent + n }
  | markValidated (s : AmpState) :
      s.bytesRecv > 0 ->
      Step s { s with validated := true }

inductive Reachable : AmpState -> Prop where
  | base : Reachable { validated := false, bytesRecv := 0, bytesSent := 0 }
  | step {s s' : AmpState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (s.validated = false -> s.bytesSent ≤ 3 * s.bytesRecv) ∧
    (s.validated = true -> s.bytesRecv > 0)

end Autoprize
