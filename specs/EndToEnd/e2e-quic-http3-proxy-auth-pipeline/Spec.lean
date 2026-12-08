namespace Autoprize

structure H3Req where
  streamId    : Nat
  tenantId    : Nat
  credTenant  : Nat
  credJti     : Nat
  deriving DecidableEq

structure H3StackState where
  addrValidated : Bool
  tls13Ready    : Bool
  draining      : Bool
  maxStreams    : Nat
  rlRemaining   : Nat
  revokedJtis   : List Nat
  openedStreams : List Nat
  backendLog    : List H3Req
  deriving DecidableEq

inductive Step : H3StackState -> H3StackState -> Prop where
  | validateAddr (s : H3StackState) :
      Step s { s with addrValidated := true }
  | finishTls13 (s : H3StackState) :
      s.addrValidated = true ->
      Step s { s with tls13Ready := true }
  | raiseMaxStreams (s : H3StackState) (m : Nat) :
      Step s { s with maxStreams := max s.maxStreams m }
  | revokeJti (s : H3StackState) (jti : Nat) :
      Step s { s with revokedJtis := jti :: s.revokedJtis }
  | beginDrain (s : H3StackState) :
      Step s { s with draining := true }
  | dispatchH3 (s : H3StackState) (r : H3Req) :
      s.addrValidated = true ->
      s.tls13Ready = true ->
      s.draining = false ->
      r.streamId % 4 = 0 ->
      r.streamId / 4 < s.maxStreams ->
      r.streamId ∉ s.openedStreams ->
      s.rlRemaining > 0 ->
      r.credTenant = r.tenantId ->
      r.credJti ∉ s.revokedJtis ->
      Step s { s with
        rlRemaining := s.rlRemaining - 1
        openedStreams := r.streamId :: s.openedStreams
        backendLog := r :: s.backendLog }

inductive Reachable (initMax initRl : Nat) : H3StackState -> Prop where
  | base : Reachable initMax initRl {
      addrValidated := false, tls13Ready := false, draining := false,
      maxStreams := initMax, rlRemaining := initRl,
      revokedJtis := [], openedStreams := [], backendLog := [] }
  | step {s s' : H3StackState} : Reachable initMax initRl s -> Step s s' -> Reachable initMax initRl s'

def Statement : Prop :=
  ∀ initMax initRl s, Reachable initMax initRl s ->
    (s.tls13Ready = true -> s.addrValidated = true) ∧
    (s.tls13Ready = false -> s.backendLog = []) ∧
    s.openedStreams.Nodup ∧
    s.backendLog.length + s.rlRemaining = initRl ∧
    (∀ r ∈ s.backendLog,
      r.streamId % 4 = 0 ∧ r.streamId / 4 < s.maxStreams ∧ r.credTenant = r.tenantId)

end Autoprize
