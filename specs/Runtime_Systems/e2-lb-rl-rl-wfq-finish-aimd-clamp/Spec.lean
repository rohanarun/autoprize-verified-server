namespace Autoprize

def PRlWfqFinish8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 4096 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 4096 →
    1 ≤ PRlWfqFinish8Aimd cur ok ∧ PRlWfqFinish8Aimd cur ok ≤ 4096

end Autoprize
