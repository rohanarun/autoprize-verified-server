namespace Autoprize

def PQuicCidRetire8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 8 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 8 →
    1 ≤ PQuicCidRetire8Aimd cur ok ∧ PQuicCidRetire8Aimd cur ok ≤ 8

end Autoprize
