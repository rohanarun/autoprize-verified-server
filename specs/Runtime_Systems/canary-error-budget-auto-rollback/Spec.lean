namespace Autoprize

inductive CanaryPhase where
  | progressing
  | promoted
  | aborted
  deriving DecidableEq, Repr

structure SloCanary where
  phase : CanaryPhase
  breached : Bool
  reqs : Nat
  errs : Nat
  maxErrPermille : Nat
  deriving DecidableEq, Repr

inductive SloStep : SloCanary → SloCanary → Prop where
  | recordOk (s : SloCanary) (h : s.phase = .progressing) :
      SloStep s { s with reqs := s.reqs + 1 }
  | recordErr (s : SloCanary) (h : s.phase = .progressing) :
      SloStep s { s with reqs := s.reqs + 1, errs := s.errs + 1 }
  | triggerBreach (s : SloCanary) (h : s.phase = .progressing)
      (hRate : s.reqs * s.maxErrPermille < s.errs * 1000) :
      SloStep s { s with phase := .aborted, breached := true }
  | promote (s : SloCanary) (h : s.phase = .progressing)
      (hClean : s.breached = false)
      (hOk : s.errs * 1000 ≤ s.reqs * s.maxErrPermille) :
      SloStep s { s with phase := .promoted }

inductive SloReach : SloCanary → SloCanary → Prop where
  | refl (s : SloCanary) : SloReach s s
  | step {s1 s2 s3 : SloCanary} : SloStep s1 s2 → SloReach s2 s3 → SloReach s1 s3

def Statement : Prop :=
  (∀ (maxP : Nat) (s : SloCanary),
    SloReach { phase := .progressing, breached := false, reqs := 0, errs := 0, maxErrPermille := maxP } s →
    (s.phase = .promoted → s.breached = false ∧ s.errs * 1000 ≤ s.reqs * maxP)) ∧
  (∀ s1 s2 : SloCanary, s1.phase = .aborted → SloReach s1 s2 → s2.phase = .aborted)

end Autoprize