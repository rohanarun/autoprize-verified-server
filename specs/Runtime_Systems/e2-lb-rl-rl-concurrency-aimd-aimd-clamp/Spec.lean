namespace Autoprize

def PRlConcurrencyAimd8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 512 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 512 →
    1 ≤ PRlConcurrencyAimd8Aimd cur ok ∧ PRlConcurrencyAimd8Aimd cur ok ≤ 512

end Autoprize
