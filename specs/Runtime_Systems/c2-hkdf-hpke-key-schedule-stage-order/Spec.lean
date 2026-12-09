namespace Autoprize

def PHpkeKeySchedule1Advance (stage : Nat) : Nat :=
  if stage < 18 then stage + 1 else stage

def PHpkeKeySchedule1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PHpkeKeySchedule1Run n (PHpkeKeySchedule1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 18 → s ≤ PHpkeKeySchedule1Run n s ∧ PHpkeKeySchedule1Run n s ≤ 18

end Autoprize
