namespace Autoprize

structure Lease where
  holder    : Nat
  expiresAt : Nat
  deriving DecidableEq

structure State where
  now    : Nat
  lease  : Option Lease
  active : List (Nat × Nat)   -- (timestamp, holder) actions executed while holding lease

def initState : State :=
  { now := 0, lease := none, active := [] }

inductive Step : State -> State -> Prop where
  | tick (s : State) (dt : Nat) :
      Step s { s with now := s.now + dt }
  | acquire (s : State) (h ttl : Nat)
      (hPos : ttl ≥ 1)
      (hExpired : ∀ l, s.lease = some l -> l.expiresAt ≤ s.now) :
      Step s { s with lease := some { holder := h, expiresAt := s.now + ttl } }
  | renew (s : State) (l : Lease) (ttl : Nat)
      (hCur : s.lease = some l)
      (hValid : s.now < l.expiresAt)
      (hPos : ttl ≥ 1) :
      Step s { s with lease := some { holder := l.holder, expiresAt := s.now + ttl } }
  | actAsLeader (s : State) (l : Lease)
      (hCur : s.lease = some l)
      (hValid : s.now < l.expiresAt) :
      Step s { s with active := (s.now, l.holder) :: s.active }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s ->
    ∀ t h1 h2, (t, h1) ∈ s.active -> (t, h2) ∈ s.active -> h1 = h2

end Autoprize
