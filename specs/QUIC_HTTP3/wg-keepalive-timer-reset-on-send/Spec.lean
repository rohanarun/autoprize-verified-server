namespace Autoprize

structure KeepaliveState where
  interval : Nat
  idleTicks : Nat
  keepalivesSent : Nat
  deriving DecidableEq, Repr

inductive KaStep : KeepaliveState → KeepaliveState → Prop where
  | sendData (s : KeepaliveState) :
      KaStep s { s with idleTicks := 0 }
  | tickIdle (s : KeepaliveState) (h : s.idleTicks + 1 < s.interval) :
      KaStep s { s with idleTicks := s.idleTicks + 1 }
  | tickEmitKeepalive (s : KeepaliveState) (h : s.interval ≤ s.idleTicks + 1) :
      KaStep s { s with idleTicks := 0, keepalivesSent := s.keepalivesSent + 1 }

inductive KaReach : KeepaliveState → KeepaliveState → Prop where
  | refl (s : KeepaliveState) : KaReach s s
  | step {s1 s2 s3 : KeepaliveState} : KaStep s1 s2 → KaReach s2 s3 → KaReach s1 s3

def Statement : Prop :=
  ∀ (interval : Nat) (s : KeepaliveState),
    0 < interval →
    KaReach { interval := interval, idleTicks := 0, keepalivesSent := 0 } s →
    s.interval = interval ∧ s.idleTicks < interval

end Autoprize