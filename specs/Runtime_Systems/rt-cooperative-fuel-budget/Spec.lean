namespace Autoprize

structure PollExec where
  fuel : Nat
  stepsTaken : Nat

inductive PollStep : PollExec → PollExec → Prop
  | consume (s : PollExec) (cost : Nat) (hPos : cost ≥ 1) (hEnough : cost ≤ s.fuel) :
      PollStep s ⟨s.fuel - cost, s.stepsTaken + 1⟩

inductive PollReach : PollExec → PollExec → Prop
  | refl (s : PollExec) : PollReach s s
  | step {s1 s2 s3 : PollExec} : PollReach s1 s2 → PollStep s2 s3 → PollReach s1 s3

def Statement : Prop :=
  ∀ (budget : Nat) (s : PollExec),
    PollReach ⟨budget, 0⟩ s →
    s.stepsTaken + s.fuel ≤ budget ∧ s.stepsTaken ≤ budget

end Autoprize