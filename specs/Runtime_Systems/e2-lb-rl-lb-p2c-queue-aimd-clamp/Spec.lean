namespace Autoprize

def PLbP2cQueue8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 128 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 128 →
    1 ≤ PLbP2cQueue8Aimd cur ok ∧ PLbP2cQueue8Aimd cur ok ≤ 128

end Autoprize
