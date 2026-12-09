namespace Autoprize

def PTls13ClientAts1Advance (stage : Nat) : Nat :=
  if stage < 12 then stage + 1 else stage

def PTls13ClientAts1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ClientAts1Run n (PTls13ClientAts1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 12 → s ≤ PTls13ClientAts1Run n s ∧ PTls13ClientAts1Run n s ≤ 12

end Autoprize
