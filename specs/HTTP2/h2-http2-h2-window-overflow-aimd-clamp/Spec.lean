namespace Autoprize

def PH2WindowOverflow8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 2147483647 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 2147483647 →
    1 ≤ PH2WindowOverflow8Aimd cur ok ∧ PH2WindowOverflow8Aimd cur ok ≤ 2147483647

end Autoprize
