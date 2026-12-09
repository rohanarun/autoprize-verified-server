namespace Autoprize

def PQuicPtoBackoff8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 60000 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 60000 →
    1 ≤ PQuicPtoBackoff8Aimd cur ok ∧ PQuicPtoBackoff8Aimd cur ok ≤ 60000

end Autoprize
