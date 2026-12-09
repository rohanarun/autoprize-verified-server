namespace Autoprize

def PLsmManifestVer7Put (sz : Nat) (isInsert : Bool) : Nat :=
  if isInsert then min (sz + 1) 1024 else sz - 1

def PLsmManifestVer7Run (sz : Nat) (ops : List Bool) : Nat := ops.foldl PLsmManifestVer7Put sz

def Statement : Prop :=
  ∀ ops : List Bool, ∀ sz : Nat, sz ≤ 1024 → PLsmManifestVer7Run sz ops ≤ 1024

end Autoprize
