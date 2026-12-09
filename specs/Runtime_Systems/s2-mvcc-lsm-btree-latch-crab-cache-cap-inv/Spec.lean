namespace Autoprize

def PBtreeLatchCrab7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 64 else sz - 1

def PBtreeLatchCrab7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PBtreeLatchCrab7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 64 → PBtreeLatchCrab7Run sz ops ≤ 64

end Autoprize
