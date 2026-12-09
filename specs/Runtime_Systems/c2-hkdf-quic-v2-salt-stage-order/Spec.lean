namespace Autoprize

def PQuicV2Salt1Advance (stage : Nat) : Nat :=
  if stage < 15 then stage + 1 else stage

def PQuicV2Salt1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PQuicV2Salt1Run n (PQuicV2Salt1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 15 → s ≤ PQuicV2Salt1Run n s ∧ PQuicV2Salt1Run n s ≤ 15

end Autoprize
