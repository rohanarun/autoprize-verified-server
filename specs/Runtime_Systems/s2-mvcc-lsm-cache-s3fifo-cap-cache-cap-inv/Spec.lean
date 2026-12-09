namespace Autoprize

def PCacheS3fifoCap7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 1024 else sz - 1

def PCacheS3fifoCap7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PCacheS3fifoCap7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 1024 → PCacheS3fifoCap7Run sz ops ≤ 1024

end Autoprize
