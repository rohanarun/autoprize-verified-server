namespace Autoprize

def PTls13ExporterSecret1Advance (stage : Nat) : Nat :=
  if stage < 7 then stage + 1 else stage

def PTls13ExporterSecret1Run : Nat → Nat → Nat
  | 0, s => s
  | n + 1, s => PTls13ExporterSecret1Run n (PTls13ExporterSecret1Advance s)

def Statement : Prop :=
  ∀ n s : Nat, s ≤ 7 → s ≤ PTls13ExporterSecret1Run n s ∧ PTls13ExporterSecret1Run n s ≤ 7

end Autoprize
