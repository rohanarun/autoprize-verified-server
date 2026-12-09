namespace Autoprize

def PBtreeSplitBal7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 256 else sz - 1

def PBtreeSplitBal7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PBtreeSplitBal7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 256 → PBtreeSplitBal7Run sz ops ≤ 256

end Autoprize
