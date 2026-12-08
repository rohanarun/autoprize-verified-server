namespace Autoprize

inductive ClientPhase where
  | waitSh
  | waitShAfterHrr
  | connected
  | aborted
deriving DecidableEq

structure ClientState where
  phase : ClientPhase
  hrrCount : Nat

inductive ClientStep : ClientState → ClientState → Prop where
  | recvFirstHrr (s : ClientState) (h : s.phase = .waitSh) :
      ClientStep s { phase := .waitShAfterHrr, hrrCount := s.hrrCount + 1 }
  | recvSecondHrr (s : ClientState) (h : s.phase = .waitShAfterHrr) :
      ClientStep s { phase := .aborted, hrrCount := s.hrrCount }
  | recvSh (s : ClientState) (h : s.phase = .waitSh ∨ s.phase = .waitShAfterHrr) :
      ClientStep s { phase := .connected, hrrCount := s.hrrCount }

inductive ClientReach : ClientState → Prop where
  | init : ClientReach { phase := .waitSh, hrrCount := 0 }
  | step {s1 s2} : ClientReach s1 → ClientStep s1 s2 → ClientReach s2

def Statement : Prop :=
  ∀ s : ClientState,
    ClientReach s →
    s.hrrCount ≤ 1 ∧
    (s.phase = .waitSh → s.hrrCount = 0) ∧
    (s.phase = .waitShAfterHrr → s.hrrCount = 1)

end Autoprize