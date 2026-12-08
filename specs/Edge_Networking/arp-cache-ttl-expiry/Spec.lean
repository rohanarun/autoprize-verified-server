namespace Autoprize

structure ArpEntry where
  ip        : Nat
  mac       : Nat
  expiresAt : Nat
  deriving DecidableEq

structure State where
  now   : Nat
  table : List ArpEntry

def initState : State :=
  { now := 0, table := [] }

def pruneExpired (now : Nat) (t : List ArpEntry) : List ArpEntry :=
  t.filter (fun e => decide (now < e.expiresAt))

inductive Step : State -> State -> Prop where
  | learn (s : State) (ip mac ttl : Nat)
      (hPos : ttl ≥ 1) :
      Step s { s with table := { ip := ip, mac := mac, expiresAt := s.now + ttl } :: s.table }
  | tick (s : State) (dt : Nat) :
      Step s { now := s.now + dt, table := pruneExpired (s.now + dt) s.table }

inductive Reachable : State -> Prop where
  | init : Reachable initState
  | step {s s' : State} : Reachable s -> Step s s' -> Reachable s'

def Statement : Prop :=
  ∀ s, Reachable s -> ∀ e ∈ s.table, s.now < e.expiresAt

end Autoprize
