namespace Autoprize

def PTls13EarlySecret1Advance (stage : Nat) : Nat :=
  if stage < 4 then stage + 1 else stage

def PTls13EarlySecret1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13EarlySecret1Run n (PTls13EarlySecret1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 4 → s ≤ PTls13EarlySecret1Run n s ∧ PTls13EarlySecret1Run n s ≤ 4

end Autoprize
