namespace Autoprize

def PJwtCekDerive1Advance (stage : Nat) : Nat :=
  if stage < 23 then stage + 1 else stage

def PJwtCekDerive1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PJwtCekDerive1Run n (PJwtCekDerive1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 23 → s ≤ PJwtCekDerive1Run n s ∧ PJwtCekDerive1Run n s ≤ 23

end Autoprize
