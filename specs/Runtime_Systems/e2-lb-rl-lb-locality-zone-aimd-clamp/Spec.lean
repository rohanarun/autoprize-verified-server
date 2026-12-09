namespace Autoprize

def PLbLocalityZone8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 100 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 100 →
    1 ≤ PLbLocalityZone8Aimd cur ok ∧ PLbLocalityZone8Aimd cur ok ≤ 100

end Autoprize
