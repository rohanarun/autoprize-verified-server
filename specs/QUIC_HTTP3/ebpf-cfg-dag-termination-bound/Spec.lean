namespace Autoprize

structure EbpfExec where
  pc : Nat
  stepsExecuted : Nat
  maxInsns : Nat
  halted : Bool
  deriving DecidableEq, Repr

inductive EbpfStep : EbpfExec → EbpfExec → Prop where
  | stepForward (e : EbpfExec) (nextPc : Nat)
      (hRun : e.halted = false)
      (hBudget : e.stepsExecuted < e.maxInsns)
      (hFwd : e.pc < nextPc) :
      EbpfStep e { e with pc := nextPc, stepsExecuted := e.stepsExecuted + 1 }
  | exitProg (e : EbpfExec)
      (hRun : e.halted = false)
      (hBudget : e.stepsExecuted < e.maxInsns) :
      EbpfStep e { e with stepsExecuted := e.stepsExecuted + 1, halted := true }

inductive EbpfReach : EbpfExec → EbpfExec → Prop where
  | refl (e : EbpfExec) : EbpfReach e e
  | step {e1 e2 e3 : EbpfExec} : EbpfStep e1 e2 → EbpfReach e2 e3 → EbpfReach e1 e3

def Statement : Prop :=
  (∀ (maxInsns : Nat) (e : EbpfExec),
    EbpfReach { pc := 0, stepsExecuted := 0, maxInsns := maxInsns, halted := false } e →
    e.stepsExecuted ≤ maxInsns ∧ e.maxInsns = maxInsns) ∧
  (∀ e1 e2 : EbpfExec, EbpfStep e1 e2 → e2.maxInsns - e2.stepsExecuted < e1.maxInsns - e1.stepsExecuted)

end Autoprize