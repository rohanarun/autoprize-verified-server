namespace Autoprize

def countFin : (n : Nat) -> (Fin n -> Bool) -> Nat
  | 0, _ => 0
  | n + 1, p =>
      (if p ⟨n, Nat.lt_succ_self n⟩ then 1 else 0) +
      countFin n (fun i => p ⟨i.1, Nat.lt_succ_of_lt i.2⟩)

def IsQuorum (n : Nat) (q : Fin n -> Bool) : Prop :=
  2 * countFin n q > n

structure Entry where
  term : Nat
  cmd  : Nat
  deriving DecidableEq

def lastTerm (l : List Entry) : Nat :=
  match l.getLast? with
  | none => 0
  | some e => e.term

/-- Raft §5.4.1 up-to-date log comparison: candLog is at least as up-to-date as voterLog. -/
def UpToDate (candLog voterLog : List Entry) : Prop :=
  lastTerm candLog > lastTerm voterLog ∨
  (lastTerm candLog = lastTerm voterLog ∧ candLog.length ≥ voterLog.length)

structure State (n : Nat) where
  log         : Fin n -> List Entry
  currentTerm : Fin n -> Nat
  leader      : Nat -> Option (Fin n)
  committed   : List (Nat × Entry)   -- (index, entry) committed by a leader's current-term quorum

def initState (n : Nat) : State n :=
  { log := fun _ => []
    currentTerm := fun _ => 0
    leader := fun _ => none
    committed := [] }

inductive Step (n : Nat) : State n -> State n -> Prop where
  | elect (s : State n) (t : Nat) (cand : Fin n) (q : Fin n -> Bool)
      (hPos : t ≥ 1)
      (hNoLeader : s.leader t = none)
      (hQuorum : IsQuorum n q)
      (hTerm : ∀ v, q v = true -> s.currentTerm v < t)
      (hUpToDate : ∀ v, q v = true -> UpToDate (s.log cand) (s.log v)) :
      Step n s
        { log := s.log
          currentTerm := fun v => if q v then t else s.currentTerm v
          leader := fun t' => if t' = t then some cand else s.leader t'
          committed := s.committed }
  | leaderAppend (s : State n) (t cmd : Nat) (ldr : Fin n)
      (hLeader : s.leader t = some ldr)
      (hCur : s.currentTerm ldr = t) :
      Step n s
        { s with log := fun v => if v = ldr then s.log ldr ++ [{ term := t, cmd := cmd }] else s.log v }
  | replicate (s : State n) (src dst : Fin n) (prevLen : Nat) (e : Entry)
      (hNotLeader : s.leader (s.currentTerm dst) ≠ some dst)
      (hSrc : (s.log src)[prevLen]? = some e)
      (hPrev : prevLen = 0 ∨ (s.log dst)[prevLen - 1]? = (s.log src)[prevLen - 1]?)
      (hConflictOrNew : ∀ e', (s.log dst)[prevLen]? = some e' -> e'.term ≠ e.term)
      (hTerm : s.currentTerm dst ≤ e.term) :
      Step n s
        { s with
          log := fun v => if v = dst then (s.log dst).take prevLen ++ [e] else s.log v
          currentTerm := fun v => if v = dst then max (s.currentTerm dst) e.term else s.currentTerm v }
  | commitEntry (s : State n) (t idx : Nat) (ldr : Fin n) (e : Entry) (q : Fin n -> Bool)
      (hLeader : s.leader t = some ldr)
      (hCur : s.currentTerm ldr = t)
      (hAt : (s.log ldr)[idx]? = some e)
      (hSameTerm : e.term = t)
      (hQuorum : IsQuorum n q)
      (hReplicated : ∀ v, q v = true -> (s.log v)[idx]? = some e) :
      Step n s
        { s with committed := (idx, e) :: s.committed }

inductive Reachable (n : Nat) : State n -> Prop where
  | init : Reachable n (initState n)
  | step {s s' : State n} : Reachable n s -> Step n s s' -> Reachable n s'

/-- Raft State Machine Safety: no two committed entries at the same index can ever disagree. -/
def Statement : Prop :=
  ∀ (n : Nat) (s : State n), Reachable n s ->
    ∀ (idx : Nat) (e1 e2 : Entry),
      (idx, e1) ∈ s.committed ->
      (idx, e2) ∈ s.committed ->
      e1 = e2

end Autoprize
