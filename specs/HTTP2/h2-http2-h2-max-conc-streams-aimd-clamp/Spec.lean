namespace Autoprize

def PH2MaxConcStreams8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 100 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 100 →
    1 ≤ PH2MaxConcStreams8Aimd cur ok ∧ PH2MaxConcStreams8Aimd cur ok ≤ 100

end Autoprize
