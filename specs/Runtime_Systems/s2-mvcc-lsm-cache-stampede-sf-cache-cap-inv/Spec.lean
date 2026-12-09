namespace Autoprize

def PCacheStampedeSf7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 256 else sz - 1

def PCacheStampedeSf7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PCacheStampedeSf7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 256 → PCacheStampedeSf7Run sz ops ≤ 256

end Autoprize
