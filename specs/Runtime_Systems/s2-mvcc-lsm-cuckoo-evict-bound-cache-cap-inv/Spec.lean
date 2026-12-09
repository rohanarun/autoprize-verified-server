namespace Autoprize

def PCuckooEvictBound7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 512 else sz - 1

def PCuckooEvictBound7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PCuckooEvictBound7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 512 → PCuckooEvictBound7Run sz ops ≤ 512

end Autoprize
