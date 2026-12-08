namespace Autoprize

structure EcnState where
  minCwnd : Nat
  cwnd : Nat
  eceFlag : Bool
  curEpoch : Nat
  lastReducedEpoch : Nat
  reducedCount : Nat
  deriving DecidableEq, Repr

inductive EcnStep : EcnState → EcnState → Prop where
  | markCe (s : EcnState) :
      EcnStep s { s with eceFlag := true }
  | advanceEpoch (s : EcnState) :
      EcnStep s { s with curEpoch := s.curEpoch + 1 }
  | reactEce (s : EcnState)
      (hEce : s.eceFlag = true)
      (hNew : s.lastReducedEpoch < s.curEpoch) :
      EcnStep s {
        s with
        cwnd := max s.minCwnd (s.cwnd / 2)
        eceFlag := false
        lastReducedEpoch := s.curEpoch
        reducedCount := s.reducedCount + 1
      }
  | ackGrowth (s : EcnState) :
      EcnStep s { s with cwnd := s.cwnd + 1 }

inductive EcnReach : EcnState → EcnState → Prop where
  | refl (s : EcnState) : EcnReach s s
  | step {s1 s2 s3 : EcnState} : EcnStep s1 s2 → EcnReach s2 s3 → EcnReach s1 s3

def Statement : Prop :=
  ∀ (minCwnd initCwnd : Nat) (s : EcnState),
    minCwnd ≤ initCwnd →
    EcnReach { minCwnd := minCwnd, cwnd := initCwnd, eceFlag := false, curEpoch := 1, lastReducedEpoch := 0, reducedCount := 0 } s →
    s.minCwnd ≤ s.cwnd ∧ s.lastReducedEpoch ≤ s.curEpoch ∧ s.reducedCount ≤ s.lastReducedEpoch

end Autoprize