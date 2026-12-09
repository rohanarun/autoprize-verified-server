namespace Autoprize

def PQuicCubicCwnd8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 131072 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 131072 →
    1 ≤ PQuicCubicCwnd8Aimd cur ok ∧ PQuicCubicCwnd8Aimd cur ok ≤ 131072

end Autoprize
