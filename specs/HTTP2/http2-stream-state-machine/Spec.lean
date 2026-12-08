namespace Autoprize

def maxWindow : Nat := 2147483647   -- 2^31 - 1 (RFC 9113 §6.9.1)
def initWindow : Nat := 65535       -- RFC 9113 §6.9.2

inductive StreamState where
  | idle
  | open_
  | halfClosedRemote
  | closed
  deriving DecidableEq

structure State where
  connWin      : Nat
  streams      : Nat -> StreamState
  streamWin    : Nat -> Nat
  goawayLastId : Option Nat
  acceptedData : List (Nat × Nat)   -- (streamId, bytes) accepted by application

def initState : State :=
  { connWin := initWindow
    streams := fun _ => .idle
    streamWin := fun _ => initWindow
    goawayLastId := none
    acceptedData := [] }

def allowedByGoaway (g : Option Nat) (sid : Nat) : Prop :=
  match g with
  | none => True
  | some lastId => sid ≤ lastId

inductive Step : State -> State -> Prop where
  | recvHeaders (s : State) (sid : Nat) (endStream : Bool)
      (hOdd : sid % 2 = 1)
      (hIdle : s.streams sid = .idle)
      (hGoaway : allowedByGoaway s.goawayLastId sid) :
      Step s
        { s with streams := fun i => if i = sid then (if endStream then .halfClosedRemote else .open_) else s.streams i }
  | recvData (s : State) (sid len : Nat) (endStream : Bool)
      (hOpen : s.streams sid = .open_)
      (hConnWin : len ≤ s.connWin)
      (hStrWin : len ≤ s.streamWin sid) :
      Step s
        { s with
          connWin := s.connWin - len
          streamWin := fun i => if i = sid then s.streamWin sid - len else s.streamWin i
          streams := fun i => if i = sid && endStream then .halfClosedRemote else s.streams i
          acceptedData := (sid, len) :: s.acceptedData }
  | sendEndStream (s : State) (sid : Nat)
      (hHalf : s.streams sid = .halfClosedRemote) :
      Step s { s with streams := fun i => if i = sid then .closed else s.streams i }
  | recvRstStream (s : State) (sid : Nat)
      (hNotIdle : s.streams sid ≠ .idle) :
      Step s { s with streams := fun i => if i = sid then .closed else s.streams i }
  | connWindowUpdate (s : State) (inc : Nat)
      (hPos : inc ≥ 1)
      (hNoOverflow : s.connWin + inc ≤ maxWindow) :
      Step s { s with connWin := s.connWin + inc }
  | streamWindowUpdate (s : State) (sid inc : Nat)
      (hPos : inc ≥ 1)
      (hNoOverflow : s.streamWin sid + inc ≤ maxWindow) :
      Step s { s with streamWin := fun i => if i = sid then s.streamWin sid + inc else s.streamWin i }
  | sendGoaway (s : State) (lastId : Nat)
      (hMono : ∀ prev, s.goawayLastId = some prev -> lastId ≤ prev) :
      Step s { s with goawayLastId := some lastId }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

/-- HTTP/2 Server Safety:
    (1) Connection and per-stream windows never exceed maxWindow (2^31 - 1);
    (2) Closed streams are permanently terminal (never reopen or accept new DATA);
    (3) After GOAWAY(lastId), no previously-idle stream with sid > lastId can ever open. -/
def Statement : Prop :=
  (∀ s, Reachable s -> s.connWin ≤ maxWindow ∧ ∀ sid, s.streamWin sid ≤ maxWindow) ∧
  (∀ s s' sid, Reachable s -> MultiStep s s' -> s.streams sid = .closed -> s'.streams sid = .closed) ∧
  (∀ s s' sid lastId,
    Reachable s -> MultiStep s s' ->
    s.goawayLastId = some lastId ->
    s.streams sid = .idle ->
    sid > lastId ->
    s'.streams sid = .idle)

end Autoprize
