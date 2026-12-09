namespace Autoprize

def PQuicInitialSalt1Advance (stage : Nat) : Nat :=
  if stage < 14 then stage + 1 else stage

def PQuicInitialSalt1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PQuicInitialSalt1Run n (PQuicInitialSalt1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 14 → s ≤ PQuicInitialSalt1Run n s ∧ PQuicInitialSalt1Run n s ≤ 14

end Autoprize
