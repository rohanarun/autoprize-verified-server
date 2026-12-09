namespace Autoprize

def PQuicHpKey1Advance (stage : Nat) : Nat :=
  if stage < 16 then stage + 1 else stage

def PQuicHpKey1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PQuicHpKey1Run n (PQuicHpKey1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 16 → s ≤ PQuicHpKey1Run n s ∧ PQuicHpKey1Run n s ≤ 16

end Autoprize
