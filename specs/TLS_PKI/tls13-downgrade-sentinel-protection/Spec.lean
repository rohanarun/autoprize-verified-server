namespace Autoprize

inductive TlsVer where
  | v11 | v12 | v13
  deriving DecidableEq

inductive ClientPhase where
  | init | waitSH | connected | aborted
  deriving DecidableEq

structure ClientState where
  phase      : ClientPhase
  ver        : TlsVer
  sawSentinel : Bool
  deriving DecidableEq

inductive Step : ClientState -> ClientState -> Prop where
  | sendCH (s : ClientState) :
      s.phase = .init ->
      Step s { s with phase := .waitSH }
  | recvSH13 (s : ClientState) (sent : Bool) :
      s.phase = .waitSH ->
      Step s { phase := .connected, ver := .v13, sawSentinel := sent }
  | recvSHDowngrade (s : ClientState) (v : TlsVer) (sent : Bool) :
      s.phase = .waitSH ->
      v ≠ .v13 ->
      Step s (if sent then { phase := .aborted, ver := v, sawSentinel := true }
              else { phase := .connected, ver := v, sawSentinel := false })
  | abortAny (s : ClientState) :
      s.phase ≠ .aborted ->
      Step s { s with phase := .aborted }

inductive Reachable : ClientState -> Prop where
  | base : Reachable { phase := .init, ver := .v13, sawSentinel := false }
  | step {s s' : ClientState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s -> s.phase = .connected -> s.sawSentinel = true -> s.ver = .v13

end Autoprize
