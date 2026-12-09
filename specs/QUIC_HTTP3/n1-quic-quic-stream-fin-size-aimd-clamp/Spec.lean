namespace Autoprize

def PQuicStreamFinSize8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 65536 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 65536 →
    1 ≤ PQuicStreamFinSize8Aimd cur ok ∧ PQuicStreamFinSize8Aimd cur ok ≤ 65536

end Autoprize
