namespace Autoprize

def PBtreeLeafLink7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 256 else sz - 1

def PBtreeLeafLink7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PBtreeLeafLink7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 256 → PBtreeLeafLink7Run sz ops ≤ 256

end Autoprize
