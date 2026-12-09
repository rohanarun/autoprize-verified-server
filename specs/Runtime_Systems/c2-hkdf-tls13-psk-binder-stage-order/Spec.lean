namespace Autoprize

def PTls13PskBinder1Advance (stage : Nat) : Nat :=
  if stage < 9 then stage + 1 else stage

def PTls13PskBinder1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13PskBinder1Run n (PTls13PskBinder1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 9 → s ≤ PTls13PskBinder1Run n s ∧ PTls13PskBinder1Run n s ≤ 9

end Autoprize
