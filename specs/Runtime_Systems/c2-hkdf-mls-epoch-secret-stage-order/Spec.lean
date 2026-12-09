namespace Autoprize

def PMlsEpochSecret1Advance (stage : Nat) : Nat :=
  if stage < 21 then stage + 1 else stage

def PMlsEpochSecret1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PMlsEpochSecret1Run n (PMlsEpochSecret1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 21 → s ≤ PMlsEpochSecret1Run n s ∧ PMlsEpochSecret1Run n s ≤ 21

end Autoprize
