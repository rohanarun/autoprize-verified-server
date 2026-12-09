namespace Autoprize

def PMvccGcHorizon7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 1000 else sz - 1

def PMvccGcHorizon7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PMvccGcHorizon7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 1000 → PMvccGcHorizon7Run sz ops ≤ 1000

end Autoprize
