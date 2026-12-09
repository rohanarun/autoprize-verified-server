namespace Autoprize

def PTls13ServerHts1Advance (stage : Nat) : Nat :=
  if stage < 11 then stage + 1 else stage

def PTls13ServerHts1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ServerHts1Run n (PTls13ServerHts1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 11 → s ≤ PTls13ServerHts1Run n s ∧ PTls13ServerHts1Run n s ≤ 11

end Autoprize
