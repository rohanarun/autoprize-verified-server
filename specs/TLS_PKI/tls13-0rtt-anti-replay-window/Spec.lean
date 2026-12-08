namespace Autoprize

structure EarlyReq where
  nonce      : Nat
  idempotent : Bool
  deriving DecidableEq

structure ZeroRttState where
  seen     : List Nat
  executed : List EarlyReq
  deriving DecidableEq

inductive Step : ZeroRttState -> ZeroRttState -> Prop where
  | acceptEarly (s : ZeroRttState) (r : EarlyReq) :
      r.idempotent = true ->
      r.nonce ∉ s.seen ->
      Step s { seen := r.nonce :: s.seen, executed := r :: s.executed }
  | rejectEarly (s : ZeroRttState) (r : EarlyReq) :
      Step s s

inductive Reachable : ZeroRttState -> Prop where
  | base : Reachable { seen := [], executed := [] }
  | step {s s' : ZeroRttState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ r ∈ s.executed, r.idempotent = true) ∧
    (s.executed.map EarlyReq.nonce).Nodup

end Autoprize
