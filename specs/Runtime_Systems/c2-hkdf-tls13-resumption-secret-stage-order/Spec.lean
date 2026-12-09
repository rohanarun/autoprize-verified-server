namespace Autoprize

def PTls13ResumptionSecret1Advance (stage : Nat) : Nat :=
  if stage < 8 then stage + 1 else stage

def PTls13ResumptionSecret1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ResumptionSecret1Run n (PTls13ResumptionSecret1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 8 → s ≤ PTls13ResumptionSecret1Run n s ∧ PTls13ResumptionSecret1Run n s ≤ 8

end Autoprize
