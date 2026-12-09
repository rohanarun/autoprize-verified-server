namespace Autoprize

def PQuicDplpmtudProbe8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 1500 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 1500 →
    1 ≤ PQuicDplpmtudProbe8Aimd cur ok ∧ PQuicDplpmtudProbe8Aimd cur ok ≤ 1500

end Autoprize
