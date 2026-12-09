namespace Autoprize

def PQuicPathChallenge8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 16 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 16 →
    1 ≤ PQuicPathChallenge8Aimd cur ok ∧ PQuicPathChallenge8Aimd cur ok ≤ 16

end Autoprize
