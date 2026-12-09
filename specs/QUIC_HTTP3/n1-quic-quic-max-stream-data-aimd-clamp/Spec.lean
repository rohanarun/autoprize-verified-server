namespace Autoprize

def PQuicMaxStreamData8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 32768 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 32768 →
    1 ≤ PQuicMaxStreamData8Aimd cur ok ∧ PQuicMaxStreamData8Aimd cur ok ≤ 32768

end Autoprize
