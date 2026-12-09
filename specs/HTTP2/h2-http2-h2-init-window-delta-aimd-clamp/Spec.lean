namespace Autoprize

def PH2InitWindowDelta8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 65535 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 65535 →
    1 ≤ PH2InitWindowDelta8Aimd cur ok ∧ PH2InitWindowDelta8Aimd cur ok ≤ 65535

end Autoprize
