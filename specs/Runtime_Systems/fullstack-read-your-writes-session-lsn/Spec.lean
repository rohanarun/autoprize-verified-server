namespace Autoprize

structure Replica where
  nodeId     : Nat
  appliedLsn : Nat

def findFreshReplica (sessionLsn : Nat) : List Replica -> Option Replica
  | [] => none
  | r :: rest => if sessionLsn ≤ r.appliedLsn then some r else findFreshReplica sessionLsn rest

def routeReadLsn (sessionLsn primaryLsn : Nat) (replicas : List Replica) : Nat :=
  match findFreshReplica sessionLsn replicas with
  | some r => r.appliedLsn
  | none => primaryLsn

def Statement : Prop :=
  ∀ (sessionLsn primaryLsn : Nat) (replicas : List Replica),
    sessionLsn ≤ primaryLsn ->
    sessionLsn ≤ routeReadLsn sessionLsn primaryLsn replicas

end Autoprize
