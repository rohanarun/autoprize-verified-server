namespace Autoprize

def PTls13ClientHts1Advance (stage : Nat) : Nat :=
  if stage < 10 then stage + 1 else stage

def PTls13ClientHts1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ClientHts1Run n (PTls13ClientHts1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 10 → s ≤ PTls13ClientHts1Run n s ∧ PTls13ClientHts1Run n s ≤ 10

end Autoprize
