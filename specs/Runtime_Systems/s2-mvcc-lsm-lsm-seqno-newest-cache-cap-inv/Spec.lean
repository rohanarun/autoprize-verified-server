namespace Autoprize

def PLsmSeqnoNewest7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 2048 else sz - 1

def PLsmSeqnoNewest7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PLsmSeqnoNewest7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 2048 → PLsmSeqnoNewest7Run sz ops ≤ 2048

end Autoprize
