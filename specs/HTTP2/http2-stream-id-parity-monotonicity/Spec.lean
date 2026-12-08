namespace Autoprize

structure AllocState where
  lastClient : Nat
  lastServer : Nat
  clientIds  : List Nat
  serverIds  : List Nat
  deriving DecidableEq

inductive Step : AllocState -> AllocState -> Prop where
  | openClient (s : AllocState) (sid : Nat) :
      sid % 2 = 1 -> sid > s.lastClient ->
      Step s { s with lastClient := sid, clientIds := sid :: s.clientIds }
  | openServer (s : AllocState) (sid : Nat) :
      sid % 2 = 0 -> sid > 0 -> sid > s.lastServer ->
      Step s { s with lastServer := sid, serverIds := sid :: s.serverIds }

inductive Reachable : AllocState -> Prop where
  | base : Reachable { lastClient := 0, lastServer := 0, clientIds := [], serverIds := [] }
  | step {s s' : AllocState} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    (∀ c ∈ s.clientIds, c % 2 = 1 ∧ c ≤ s.lastClient) ∧
    (∀ v ∈ s.serverIds, v % 2 = 0 ∧ v > 0 ∧ v ≤ s.lastServer) ∧
    s.clientIds.Nodup ∧
    s.serverIds.Nodup ∧
    (∀ x, x ∈ s.clientIds -> x ∉ s.serverIds)

end Autoprize
