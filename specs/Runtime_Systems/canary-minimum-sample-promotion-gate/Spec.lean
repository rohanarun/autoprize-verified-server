namespace Autoprize

structure GateState where
  minSample : Nat
  maxErrors : Nat
  observedReqs : Nat
  errorCount : Nat
  promoted : Bool
  deriving DecidableEq, Repr

inductive GateStep : GateState → GateState → Prop where
  | obsOk (s : GateState) (h : s.promoted = false) :
      GateStep s { s with observedReqs := s.observedReqs + 1 }
  | obsErr (s : GateState) (h : s.promoted = false) :
      GateStep s { s with observedReqs := s.observedReqs + 1, errorCount := s.errorCount + 1 }
  | promoteCanary (s : GateState)
      (h : s.promoted = false)
      (hSample : s.minSample ≤ s.observedReqs)
      (hErr : s.errorCount ≤ s.maxErrors) :
      GateStep s { s with promoted := true }

inductive GateReach : GateState → GateState → Prop where
  | refl (s : GateState) : GateReach s s
  | step {s1 s2 s3 : GateState} : GateStep s1 s2 → GateReach s2 s3 → GateReach s1 s3

def Statement : Prop :=
  ∀ (minS maxE : Nat) (s : GateState),
    GateReach { minSample := minS, maxErrors := maxE, observedReqs := 0, errorCount := 0, promoted := false } s →
    (s.promoted = true → minS ≤ s.observedReqs ∧ s.errorCount ≤ maxE) ∧
    (0 < minS → s.observedReqs = 0 → s.promoted = false)

end Autoprize