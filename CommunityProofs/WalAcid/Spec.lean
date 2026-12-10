-- Auto-wired verbatim from specs/Storage_Consensus/wal-crash-recovery-acid/Spec.lean (sha256:5cd0313fd96d1242)
namespace Community.WalAcid

namespace Autoprize

inductive WalRec where
  | write  (tx key val : Nat)
  | commit (tx : Nat)
  | abort  (tx : Nat)
  deriving DecidableEq

/-- Apply a single key-value update to a store. -/
def upd (m : Nat -> Nat) (k v : Nat) : Nat -> Nat :=
  fun k' => if k' = k then v else m k'

/-- Reference semantics: apply only writes belonging to committed transactions in WAL order. -/
def isCommitted (wal : List WalRec) (tx : Nat) : Bool :=
  wal.any (fun r => match r with | .commit t => t == tx | _ => false)

def refApply (base : Nat -> Nat) (wal : List WalRec) : Nat -> Nat :=
  wal.foldl (fun st r =>
    match r with
    | .write tx k v => if isCommitted wal tx then upd st k v else st
    | _ => st) base

/-- Server state with persistent checkpoint base, dirty disk pages, volatile RAM, WAL, and active txs. -/
structure State where
  checkpoint : Nat -> Nat
  disk       : Nat -> Nat
  mem        : Nat -> Nat
  wal        : List WalRec
  closed     : Nat -> Bool

def initState : State :=
  { checkpoint := fun _ => 0
    disk       := fun _ => 0
    mem        := fun _ => 0
    wal        := []
    closed     := fun _ => false }

/-- Recovery algorithm: replay committed writes from checkpoint over the durable WAL. -/
def recover (s : State) : Nat -> Nat :=
  refApply s.checkpoint s.wal

inductive Step : State -> State -> Prop where
  | writeTx (s : State) (tx k v : Nat)
      (hOpen : s.closed tx = false)
      (hNoOpenConflict : ∀ t v', .write t k v' ∈ s.wal -> t ≠ tx -> s.closed t = true) :
      Step s { s with mem := upd s.mem k v, wal := s.wal ++ [.write tx k v] }
  | commitTx (s : State) (tx : Nat)
      (hOpen : s.closed tx = false) :
      Step s { s with wal := s.wal ++ [.commit tx], closed := fun t => if t = tx then true else s.closed t }
  | abortTx (s : State) (tx : Nat)
      (hOpen : s.closed tx = false) :
      Step s { s with wal := s.wal ++ [.abort tx], closed := fun t => if t = tx then true else s.closed t }
  | flushPage (s : State) (k : Nat) :
      Step s { s with disk := upd s.disk k (s.mem k) }
  | checkpointSync (s : State)
      (hNoOpen : ∀ tx k v, .write tx k v ∈ s.wal -> s.closed tx = true) :
      Step s { checkpoint := recover s, disk := recover s, mem := recover s, wal := [], closed := s.closed }
  | crash (s : State) :
      Step s { s with mem := recover s, disk := recover s }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

/-- Reference history of all committed writes across the entire server lifetime (even across checkpoints). -/
inductive Trace : State -> (Nat -> Nat) -> Prop where
  | init : Trace initState (fun _ => 0)
  | writeTx {s : State} {hist : Nat -> Nat} (tx k v : Nat)
      (hOpen : s.closed tx = false)
      (hNoOpenConflict : ∀ t v', .write t k v' ∈ s.wal -> t ≠ tx -> s.closed t = true) :
      Trace s hist ->
      Trace { s with mem := upd s.mem k v, wal := s.wal ++ [.write tx k v] } hist
  | commitTx {s : State} {hist : Nat -> Nat} (tx : Nat)
      (hOpen : s.closed tx = false) :
      Trace s hist ->
      Trace { s with wal := s.wal ++ [.commit tx], closed := fun t => if t = tx then true else s.closed t }
        (s.wal.foldl (fun st r => match r with | .write t k v => if t = tx then upd st k v else st | _ => st) hist)
  | abortTx {s : State} {hist : Nat -> Nat} (tx : Nat)
      (hOpen : s.closed tx = false) :
      Trace s hist ->
      Trace { s with wal := s.wal ++ [.abort tx], closed := fun t => if t = tx then true else s.closed t } hist
  | flushPage {s : State} {hist : Nat -> Nat} (k : Nat) :
      Trace s hist ->
      Trace { s with disk := upd s.disk k (s.mem k) } hist
  | checkpointSync {s : State} {hist : Nat -> Nat}
      (hNoOpen : ∀ tx k v, .write tx k v ∈ s.wal -> s.closed tx = true) :
      Trace s hist ->
      Trace { checkpoint := recover s, disk := recover s, mem := recover s, wal := [], closed := s.closed } hist
  | crash {s : State} {hist : Nat -> Nat} :
      Trace s hist ->
      Trace { s with mem := recover s, disk := recover s } hist

/-- ACID Crash-Recovery Theorem: under strict 2PL write isolation (no transaction writes a key
    currently written by another open transaction), after any sequence of writes, commits, aborts,
    dirty flushes, checkpoints, and crashes, recover s equals the exact committed history for every key. -/
def Statement : Prop :=
  ∀ (s : State) (hist : Nat -> Nat),
    Trace s hist ->
    ∀ k, recover s k = hist k

end Autoprize

end Community.WalAcid
