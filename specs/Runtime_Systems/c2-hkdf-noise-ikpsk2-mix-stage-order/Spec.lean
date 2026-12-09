namespace Autoprize

def PNoiseIkpsk2Mix1Advance (stage : Nat) : Nat :=
  if stage < 20 then stage + 1 else stage

def PNoiseIkpsk2Mix1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PNoiseIkpsk2Mix1Run n (PNoiseIkpsk2Mix1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 20 → s ≤ PNoiseIkpsk2Mix1Run n s ∧ PNoiseIkpsk2Mix1Run n s ≤ 20

end Autoprize
