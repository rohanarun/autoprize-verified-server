namespace Autoprize

structure RolloutState where
  canaryPct : Nat
  stepSize : Nat
  rolledBack : Bool
  deriving DecidableEq, Repr

inductive RolloutStep : RolloutState → RolloutState → Prop where
  | promoteStep (s : RolloutState) (hNotRb : s.rolledBack = false) :
      RolloutStep s { s with canaryPct := min 100 (s.canaryPct + s.stepSize) }
  | abortRollback (s : RolloutState) :
      RolloutStep s { s with canaryPct := 0, rolledBack := true }

inductive RolloutReach : RolloutState → RolloutState → Prop where
  | refl (s : RolloutState) : RolloutReach s s
  | step {s1 s2 s3 : RolloutState} : RolloutStep s1 s2 → RolloutReach s2 s3 → RolloutReach s1 s3

def Statement : Prop :=
  ∀ (stepSize : Nat) (s : RolloutState),
    RolloutReach { canaryPct := 0, stepSize := stepSize, rolledBack := false } s →
    s.canaryPct ≤ 100 ∧ (s.rolledBack = true → s.canaryPct = 0)

end Autoprize