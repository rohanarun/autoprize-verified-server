namespace Autoprize

structure E2EReq where
  streamId     : Nat
  tenantId     : Nat
  tokenTenant  : Nat
  tokenJti     : Nat
  smugglingFree : Bool
  deriving DecidableEq

structure FullStackState where
  tls13Ready    : Bool
  goawayBound   : Option Nat
  maxConc       : Nat
  activeStreams : List Nat
  revokedJtis   : List Nat
  backendLog    : List E2EReq
  deriving DecidableEq

inductive Step : FullStackState -> FullStackState -> Prop where
  | completeTls13 (s : FullStackState) :
      Step s { s with tls13Ready := true }
  | sendGoaway (s : FullStackState) (bound : Nat) :
      (∀ b, s.goawayBound = some b -> bound ≤ b) ->
      Step s { s with goawayBound := some bound }
  | revokeJti (s : FullStackState) (jti : Nat) :
      Step s { s with revokedJtis := jti :: s.revokedJtis }
  | dispatchBackend (s : FullStackState) (r : E2EReq) :
      s.tls13Ready = true ->
      r.smugglingFree = true ->
      r.streamId % 2 = 1 ->
      r.streamId ∉ s.activeStreams ->
      s.activeStreams.length < s.maxConc ->
      (∀ b, s.goawayBound = some b -> r.streamId ≤ b) ->
      r.tokenTenant = r.tenantId ->
      r.tokenJti ∉ s.revokedJtis ->
      Step s { s with
        activeStreams := r.streamId :: s.activeStreams
        backendLog := r :: s.backendLog }
  | closeStream (s : FullStackState) (sid : Nat) :
      sid ∈ s.activeStreams ->
      Step s { s with activeStreams := s.activeStreams.erase sid }

inductive Reachable (maxConc : Nat) : FullStackState -> Prop where
  | base : Reachable maxConc {
      tls13Ready := false, goawayBound := none, maxConc := maxConc,
      activeStreams := [], revokedJtis := [], backendLog := [] }
  | step {s s' : FullStackState} : Reachable maxConc s -> Step s s' -> Reachable maxConc s'

def Statement : Prop :=
  ∀ maxConc s, Reachable maxConc s ->
    s.activeStreams.length ≤ maxConc ∧
    s.activeStreams.Nodup ∧
    (s.tls13Ready = false -> s.backendLog = []) ∧
    (∀ r ∈ s.backendLog,
      r.smugglingFree = true ∧ r.streamId % 2 = 1 ∧ r.tokenTenant = r.tenantId)

end Autoprize
