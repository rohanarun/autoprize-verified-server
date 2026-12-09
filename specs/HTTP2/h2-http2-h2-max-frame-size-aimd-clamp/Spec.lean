namespace Autoprize

def PH2MaxFrameSize8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 16384 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 16384 →
    1 ≤ PH2MaxFrameSize8Aimd cur ok ∧ PH2MaxFrameSize8Aimd cur ok ≤ 16384

end Autoprize
