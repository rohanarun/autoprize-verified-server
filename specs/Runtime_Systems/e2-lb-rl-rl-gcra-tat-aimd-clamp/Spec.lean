namespace Autoprize

def PRlGcraTat8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 10000 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 10000 →
    1 ≤ PRlGcraTat8Aimd cur ok ∧ PRlGcraTat8Aimd cur ok ≤ 10000

end Autoprize
