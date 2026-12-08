namespace Autoprize

structure DeadlineState where
  rootBudget : Nat
  remBudget : Nat
  totalElapsed : Nat
  deriving DecidableEq, Repr

inductive HopDeadlineStep : DeadlineState → DeadlineState → Prop where
  | forwardHop (s : DeadlineState) (hopLatency localCap : Nat)
      (hTime : hopLatency < s.remBudget) :
      HopDeadlineStep s {
        rootBudget := s.rootBudget
        remBudget := min (s.remBudget - hopLatency) localCap
        totalElapsed := s.totalElapsed + hopLatency
      }

inductive HopDeadlineReach : DeadlineState → DeadlineState → Prop where
  | refl (s : DeadlineState) : HopDeadlineReach s s
  | step {s1 s2 s3 : DeadlineState} : HopDeadlineStep s1 s2 → HopDeadlineReach s2 s3 → HopDeadlineReach s1 s3

def Statement : Prop :=
  ∀ (root : Nat) (s : DeadlineState),
    HopDeadlineReach { rootBudget := root, remBudget := root, totalElapsed := 0 } s →
    s.totalElapsed + s.remBudget ≤ root ∧ s.remBudget ≤ root

end Autoprize