namespace Autoprize

def PLbEwmaLatency8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 1000 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 1000 →
    1 ≤ PLbEwmaLatency8Aimd cur ok ∧ PLbEwmaLatency8Aimd cur ok ≤ 1000

end Autoprize
