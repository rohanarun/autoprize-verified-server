namespace Autoprize

def PBtreeKeyOrder7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 256 else sz - 1

def PBtreeKeyOrder7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PBtreeKeyOrder7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 256 → PBtreeKeyOrder7Run sz ops ≤ 256

end Autoprize
