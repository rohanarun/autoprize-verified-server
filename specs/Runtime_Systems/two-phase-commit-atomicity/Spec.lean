namespace Autoprize

inductive ShardState where
  | working
  | prepared
  | committed
  | aborted
  deriving DecidableEq

inductive CoordState where
  | init
  | committed
  | aborted
  deriving DecidableEq

structure State (n : Nat) where
  coord  : CoordState
  shards : Fin n -> ShardState
  votes  : Fin n -> Option Bool   -- some true = Prepared, some false = Aborted

def initState (n : Nat) : State n :=
  { coord := .init, shards := fun _ => .working, votes := fun _ => none }

inductive Step (n : Nat) : State n -> State n -> Prop where
  | votePrepare (s : State n) (i : Fin n)
      (hWork : s.shards i = .working) :
      Step n s
        { s with
          shards := fun j => if j = i then .prepared else s.shards j
          votes  := fun j => if j = i then some true else s.votes j }
  | voteAbort (s : State n) (i : Fin n)
      (hWork : s.shards i = .working) :
      Step n s
        { s with
          shards := fun j => if j = i then .aborted else s.shards j
          votes  := fun j => if j = i then some false else s.votes j }
  | coordCommit (s : State n)
      (hInit : s.coord = .init)
      (hAllPrepared : ∀ i : Fin n, s.votes i = some true) :
      Step n s { s with coord := .committed }
  | coordAbort (s : State n)
      (hInit : s.coord = .init) :
      Step n s { s with coord := .aborted }
  | shardCommit (s : State n) (i : Fin n)
      (hCoord : s.coord = .committed)
      (hPrep : s.shards i = .prepared) :
      Step n s { s with shards := fun j => if j = i then .committed else s.shards j }
  | shardAbort (s : State n) (i : Fin n)
      (hCoord : s.coord = .aborted)
      (hNotCommit : s.shards i ≠ .committed) :
      Step n s { s with shards := fun j => if j = i then .aborted else s.shards j }

inductive Reachable (n : Nat) : State n -> Prop where
  | init : Reachable n (initState n)
  | step {s s' : State n} : Reachable n s -> Step n s s' -> Reachable n s'

/-- 2PC Atomic Commitment: Agreement, Commit-Validity, and Abort-Validity across n shards. -/
def Statement : Prop :=
  ∀ (n : Nat) (s : State n), Reachable n s ->
    (∀ i j : Fin n, ¬ (s.shards i = .committed ∧ s.shards j = .aborted)) ∧
    (∀ i : Fin n, s.shards i = .committed -> ∀ j : Fin n, s.votes j = some true) ∧
    (∀ i : Fin n, s.votes i = some false -> ∀ j : Fin n, s.shards j ≠ .committed)

end Autoprize
