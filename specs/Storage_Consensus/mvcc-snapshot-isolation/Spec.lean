namespace Autoprize

structure ActiveTx where
  txId     : Nat
  startTs  : Nat
  writeSet : List (Nat × Nat)   -- (key, val)
  deriving DecidableEq

structure CommittedTx where
  txId     : Nat
  startTs  : Nat
  commitTs : Nat
  writeSet : List (Nat × Nat)
  deriving DecidableEq

structure State where
  nextTs    : Nat
  versions  : Nat -> List (Nat × Nat)   -- newest first: (commitTs, val)
  active    : List ActiveTx
  committed : List CommittedTx

def initState : State :=
  { nextTs := 1, versions := fun _ => [], active := [], committed := [] }

/-- Snapshot read of key k at timestamp ts: returns the newest version with commitTs <= ts. -/
def readAt (vs : List (Nat × Nat)) (ts : Nat) : Option Nat :=
  match vs with
  | [] => none
  | (cts, v) :: rest => if cts ≤ ts then some v else readAt rest ts

def hasWriteAfter (vs : List (Nat × Nat)) (ts : Nat) : Bool :=
  vs.any (fun p => decide (ts < p.1))

def applyWrites (cts : Nat) (ws : List (Nat × Nat)) (versions : Nat -> List (Nat × Nat)) :
    Nat -> List (Nat × Nat) :=
  ws.foldl (fun ver kv => fun k => if k = kv.1 then (cts, kv.2) :: ver k else ver k) versions

inductive Step : State -> State -> Prop where
  | beginTx (s : State) (txId : Nat)
      (hFreshA : ∀ t ∈ s.active, t.txId ≠ txId)
      (hFreshC : ∀ t ∈ s.committed, t.txId ≠ txId) :
      Step s { s with active := { txId := txId, startTs := s.nextTs - 1, writeSet := [] } :: s.active }
  | writeTx (s : State) (tx : ActiveTx) (pre post : List ActiveTx) (k v : Nat)
      (hSplit : s.active = pre ++ tx :: post) :
      Step s { s with active := pre ++ { tx with writeSet := (k, v) :: tx.writeSet } :: post }
  | commitTx (s : State) (tx : ActiveTx) (pre post : List ActiveTx)
      (hSplit : s.active = pre ++ tx :: post)
      -- First-Committer-Wins: no key in writeSet has a version committed after tx.startTs
      (hNoConflict : ∀ kv ∈ tx.writeSet, hasWriteAfter (s.versions kv.1) tx.startTs = false) :
      Step s
        { nextTs    := s.nextTs + 1
          versions  := applyWrites s.nextTs tx.writeSet s.versions
          active    := pre ++ post
          committed := { txId := tx.txId, startTs := tx.startTs, commitTs := s.nextTs, writeSet := tx.writeSet } :: s.committed }
  | abortTx (s : State) (tx : ActiveTx) (pre post : List ActiveTx)
      (hSplit : s.active = pre ++ tx :: post) :
      Step s { s with active := pre ++ post }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

def writesKey (ws : List (Nat × Nat)) (k : Nat) : Prop :=
  ∃ v, (k, v) ∈ ws

/-- MVCC Snapshot Isolation:
    (1) Snapshot reads at any ts < s.nextTs are immutable under any future transitions;
    (2) Lost-Update Freedom: no two concurrent committed transactions write the same key. -/
def Statement : Prop :=
  (∀ s s', Reachable s -> MultiStep s s' ->
    ∀ k ts, ts < s.nextTs -> readAt (s'.versions k) ts = readAt (s.versions k) ts) ∧
  (∀ s, Reachable s ->
    ∀ t1 ∈ s.committed, ∀ t2 ∈ s.committed,
      t1.txId ≠ t2.txId ->
      t1.startTs < t2.commitTs ->
      t2.startTs < t1.commitTs ->
      ∀ k, ¬ (writesKey t1.writeSet k ∧ writesKey t2.writeSet k))

end Autoprize
