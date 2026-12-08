namespace Autoprize

structure TimedTx where
  sendTime : Nat
  sessStart : Nat
  deriving DecidableEq, Repr

structure WgTimeState where
  rejectAfter : Nat
  now : Nat
  sessionStart : Nat
  txLog : List TimedTx
  deriving DecidableEq, Repr

inductive WgTimeStep : WgTimeState → WgTimeState → Prop where
  | tick (s : WgTimeState) (dt : Nat) :
      WgTimeStep s { s with now := s.now + dt }
  | sendData (s : WgTimeState) (hValid : s.now < s.sessionStart + s.rejectAfter) :
      WgTimeStep s { s with txLog := { sendTime := s.now, sessStart := s.sessionStart } :: s.txLog }
  | rehandshake (s : WgTimeState) :
      WgTimeStep s { s with sessionStart := s.now }

inductive WgTimeReach : WgTimeState → WgTimeState → Prop where
  | refl (s : WgTimeState) : WgTimeReach s s
  | step {s1 s2 s3 : WgTimeState} : WgTimeStep s1 s2 → WgTimeReach s2 s3 → WgTimeReach s1 s3

def Statement : Prop :=
  ∀ (rejectAfter t0 : Nat) (s : WgTimeState),
    WgTimeReach { rejectAfter := rejectAfter, now := t0, sessionStart := t0, txLog := [] } s →
    s.sessionStart ≤ s.now ∧
    (∀ tx : TimedTx, tx ∈ s.txLog → tx.sessStart ≤ tx.sendTime ∧ tx.sendTime < tx.sessStart + rejectAfter)

end Autoprize