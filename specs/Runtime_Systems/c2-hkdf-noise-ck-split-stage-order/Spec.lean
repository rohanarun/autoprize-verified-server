namespace Autoprize

def PNoiseCkSplit1Advance (stage : Nat) : Nat :=
  if stage < 19 then stage + 1 else stage

def PNoiseCkSplit1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PNoiseCkSplit1Run n (PNoiseCkSplit1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 19 → s ≤ PNoiseCkSplit1Run n s ∧ PNoiseCkSplit1Run n s ≤ 19

end Autoprize
