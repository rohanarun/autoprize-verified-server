namespace Autoprize

def PMvccReadYourOwn7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 1000 else sz - 1

def PMvccReadYourOwn7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PMvccReadYourOwn7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 1000 → PMvccReadYourOwn7Run sz ops ≤ 1000

end Autoprize
