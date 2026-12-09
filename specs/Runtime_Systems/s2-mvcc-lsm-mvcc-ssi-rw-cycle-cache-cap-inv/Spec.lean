namespace Autoprize

def PMvccSsiRwCycle7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 1000 else sz - 1

def PMvccSsiRwCycle7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PMvccSsiRwCycle7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 1000 → PMvccSsiRwCycle7Run sz ops ≤ 1000

end Autoprize
