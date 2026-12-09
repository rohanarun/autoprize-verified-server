namespace Autoprize

def PLbMaglevPerm8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 65537 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 65537 →
    1 ≤ PLbMaglevPerm8Aimd cur ok ∧ PLbMaglevPerm8Aimd cur ok ≤ 65537

end Autoprize
