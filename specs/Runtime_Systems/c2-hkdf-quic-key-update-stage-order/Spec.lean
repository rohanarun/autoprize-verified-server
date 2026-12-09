namespace Autoprize

def PQuicKeyUpdate1Advance (stage : Nat) : Nat :=
  if stage < 17 then stage + 1 else stage

def PQuicKeyUpdate1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PQuicKeyUpdate1Run n (PQuicKeyUpdate1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 17 → s ≤ PQuicKeyUpdate1Run n s ∧ PQuicKeyUpdate1Run n s ≤ 17

end Autoprize
