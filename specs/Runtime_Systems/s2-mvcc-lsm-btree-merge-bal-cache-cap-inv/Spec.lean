namespace Autoprize

def PBtreeMergeBal7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 256 else sz - 1

def PBtreeMergeBal7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PBtreeMergeBal7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 256 → PBtreeMergeBal7Run sz ops ≤ 256

end Autoprize
