namespace Autoprize

def PQuicAntiAmp3x8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 3600 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 3600 →
    1 ≤ PQuicAntiAmp3x8Aimd cur ok ∧ PQuicAntiAmp3x8Aimd cur ok ≤ 3600

end Autoprize
