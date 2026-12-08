namespace Autoprize

structure Session where
  sid   : Nat
  peer  : Nat   -- current client IP:port hash
  deriving DecidableEq

structure State where
  sessions : Nat -> Option Session
  cidOwner : Nat -> Option Nat     -- cid -> owning sid
  retired  : Nat -> Bool
  routed   : List (Nat × Nat)      -- (cid, sid) delivered

def initState : State :=
  { sessions := fun _ => none, cidOwner := fun _ => none, retired := fun _ => false, routed := [] }

inductive Step : State -> State -> Prop where
  | openSession (s : State) (sid cid peer : Nat)
      (hFreshS : s.sessions sid = none)
      (hFreshC : s.cidOwner cid = none)
      (hNotRet : s.retired cid = false) :
      Step s
        { s with
          sessions := fun i => if i = sid then some { sid := sid, peer := peer } else s.sessions i
          cidOwner := fun c => if c = cid then some sid else s.cidOwner c }
  | issueCID (s : State) (sid newCid : Nat) (sess : Session)
      (hSess : s.sessions sid = some sess)
      (hFreshC : s.cidOwner newCid = none)
      (hNotRet : s.retired newCid = false) :
      Step s { s with cidOwner := fun c => if c = newCid then some sid else s.cidOwner c }
  | retireCID (s : State) (cid : Nat) :
      Step s { s with retired := fun c => if c = cid then true else s.retired c }
  | migratePeer (s : State) (sid newPeer : Nat) (sess : Session)
      (hSess : s.sessions sid = some sess) :
      Step s { s with sessions := fun i => if i = sid then some { sess with peer := newPeer } else s.sessions i }
  | routePacket (s : State) (cid sid : Nat) (sess : Session)
      (hNotRet : s.retired cid = false)
      (hOwner : s.cidOwner cid = some sid)
      (hSess : s.sessions sid = some sess) :
      Step s { s with routed := (cid, sid) :: s.routed }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

inductive MultiStep : State -> State -> Prop where
  | refl (s : State) : MultiStep s s
  | step {a b c : State} : Step a b -> MultiStep b c -> MultiStep a c

/-- QUIC CID Routing Safety:
    (1) Every delivered (cid, sid) belongs to an existing session whose CID owner is uniquely sid;
    (2) Once a CID is retired, it remains permanently retired and no future step ever routes packets on it. -/
def Statement : Prop :=
  (∀ s, Reachable s ->
    ∀ cid sid, (cid, sid) ∈ s.routed ->
      s.cidOwner cid = some sid ∧ ∃ sess, s.sessions sid = some sess) ∧
  (∀ s s' cid, Reachable s -> MultiStep s s' ->
    s.retired cid = true ->
    s'.retired cid = true ∧ ∀ sid, (cid, sid) ∈ s'.routed -> (cid, sid) ∈ s.routed)

end Autoprize
