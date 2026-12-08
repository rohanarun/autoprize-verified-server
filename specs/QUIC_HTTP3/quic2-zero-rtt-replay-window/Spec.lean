namespace Autoprize

structure ZeroRttToken where
  epoch : Nat
  nonce : Nat
  deriving DecidableEq, Repr

structure ReplayState where
  curEpoch : Nat
  seen : List ZeroRttToken
  deriving DecidableEq, Repr

def noDup : List ZeroRttToken → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ noDup xs

inductive ReplayStep : ReplayState → ReplayState → Prop where
  | acceptToken (s : ReplayState) (t : ZeroRttToken)
      (hEpoch : t.epoch = s.curEpoch)
      (hFresh : t ∉ s.seen) :
      ReplayStep s { s with seen := t :: s.seen }
  | advanceEpoch (s : ReplayState) :
      ReplayStep s { curEpoch := s.curEpoch + 1, seen := s.seen }

inductive ReplayReach : ReplayState → ReplayState → Prop where
  | refl (s : ReplayState) : ReplayReach s s
  | step {s1 s2 s3 : ReplayState} : ReplayStep s1 s2 → ReplayReach s2 s3 → ReplayReach s1 s3

def Statement : Prop :=
  ∀ (e0 : Nat) (s : ReplayState),
    ReplayReach { curEpoch := e0, seen := [] } s →
    noDup s.seen ∧ e0 ≤ s.curEpoch ∧ (∀ t : ZeroRttToken, t ∈ s.seen → t.epoch ≤ s.curEpoch)

end Autoprize