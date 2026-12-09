namespace Autoprize

def PH2PaddingLen8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 255 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 255 →
    1 ≤ PH2PaddingLen8Aimd cur ok ∧ PH2PaddingLen8Aimd cur ok ≤ 255

end Autoprize
