namespace Autoprize

def PTls13HandshakeSecret1Advance (stage : Nat) : Nat :=
  if stage < 5 then stage + 1 else stage

def PTls13HandshakeSecret1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13HandshakeSecret1Run n (PTls13HandshakeSecret1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 5 → s ≤ PTls13HandshakeSecret1Run n s ∧ PTls13HandshakeSecret1Run n s ≤ 5

end Autoprize
