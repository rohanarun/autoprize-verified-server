namespace Autoprize

def PLsmTombstoneGc7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 1024 else sz - 1

def PLsmTombstoneGc7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PLsmTombstoneGc7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 1024 → PLsmTombstoneGc7Run sz ops ≤ 1024

end Autoprize
