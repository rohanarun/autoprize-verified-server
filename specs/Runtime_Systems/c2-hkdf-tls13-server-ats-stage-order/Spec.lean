namespace Autoprize

def PTls13ServerAts1Advance (stage : Nat) : Nat :=
  if stage < 13 then stage + 1 else stage

def PTls13ServerAts1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ServerAts1Run n (PTls13ServerAts1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 13 → s ≤ PTls13ServerAts1Run n s ∧ PTls13ServerAts1Run n s ≤ 13

end Autoprize
