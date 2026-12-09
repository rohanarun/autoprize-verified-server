namespace Autoprize

def PTls13MasterSecret1Advance (stage : Nat) : Nat :=
  if stage < 6 then stage + 1 else stage

def PTls13MasterSecret1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13MasterSecret1Run n (PTls13MasterSecret1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 6 → s ≤ PTls13MasterSecret1Run n s ∧ PTls13MasterSecret1Run n s ≤ 6

end Autoprize
