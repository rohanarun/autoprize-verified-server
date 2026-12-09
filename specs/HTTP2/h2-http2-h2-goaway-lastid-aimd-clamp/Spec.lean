namespace Autoprize

def PH2GoawayLastid8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 1024 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 1024 →
    1 ≤ PH2GoawayLastid8Aimd cur ok ∧ PH2GoawayLastid8Aimd cur ok ≤ 1024

end Autoprize
