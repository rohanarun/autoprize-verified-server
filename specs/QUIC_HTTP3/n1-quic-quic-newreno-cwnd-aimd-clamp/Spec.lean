namespace Autoprize

def PQuicNewrenoCwnd8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 65536 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 65536 →
    1 ≤ PQuicNewrenoCwnd8Aimd cur ok ∧ PQuicNewrenoCwnd8Aimd cur ok ≤ 65536

end Autoprize
