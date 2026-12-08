namespace Autoprize

structure ClientCert where
  spiffeId  : Nat
  chainOk   : Bool
  revoked   : Bool
  deriving DecidableEq

structure MtlsState where
  peerCert   : Option ClientCert
  authorized : List Nat
  deriving DecidableEq

inductive Step (allowlist : List Nat) : MtlsState -> MtlsState -> Prop where
  | verifyClient (s : MtlsState) (c : ClientCert) :
      c.chainOk = true -> c.revoked = false ->
      Step allowlist s { s with peerCert := some c }
  | authRpc (s : MtlsState) (c : ClientCert) :
      s.peerCert = some c ->
      c.chainOk = true ->
      c.revoked = false ->
      c.spiffeId ∈ allowlist ->
      Step allowlist s { s with authorized := c.spiffeId :: s.authorized }

inductive Reachable (allowlist : List Nat) : MtlsState -> Prop where
  | base : Reachable allowlist { peerCert := none, authorized := [] }
  | step {s s' : MtlsState} : Reachable allowlist s -> Step allowlist s s' -> Reachable allowlist s'

def Statement : Prop :=
  ∀ allowlist s, Reachable allowlist s ->
    (s.peerCert = none -> s.authorized = []) ∧
    (∀ id ∈ s.authorized, id ∈ allowlist) ∧
    (∀ c, s.peerCert = some c -> c.chainOk = true ∧ c.revoked = false)

end Autoprize
