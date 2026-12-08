namespace Autoprize

inductive TlsStatus where
  | plaintext | tls12 | tls13Connected | closed
  deriving DecidableEq

structure HttpReq where
  reqId       : Nat
  requiresTls : Bool
  deriving DecidableEq

structure ServerState where
  tls        : TlsStatus
  dispatched : List (HttpReq × TlsStatus)
  deriving DecidableEq

inductive Step : ServerState -> ServerState -> Prop where
  | upgradeTls13 (s : ServerState) :
      s.tls = .plaintext ->
      Step s { s with tls := .tls13Connected }
  | downgradeTls12 (s : ServerState) :
      s.tls = .plaintext ->
      Step s { s with tls := .tls12 }
  | handleReq (s : ServerState) (r : HttpReq) :
      s.tls ≠ .closed ->
      (r.requiresTls = true -> s.tls = .tls13Connected) ->
      Step s { s with dispatched := (r, s.tls) :: s.dispatched }
  | closeConn (s : ServerState) :
      Step s { s with tls := .closed }

inductive Reachable : ServerState -> Prop where
  | base : Reachable { tls := .plaintext, dispatched := [] }
  | step {s s' : ServerState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    ∀ entry ∈ s.dispatched,
      entry.2 ≠ .closed ∧
      (entry.1.requiresTls = true -> entry.2 = .tls13Connected)

end Autoprize
