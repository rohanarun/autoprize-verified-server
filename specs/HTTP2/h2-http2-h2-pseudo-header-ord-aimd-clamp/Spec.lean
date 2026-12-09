namespace Autoprize

def PH2PseudoHeaderOrd8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 16 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 16 →
    1 ≤ PH2PseudoHeaderOrd8Aimd cur ok ∧ PH2PseudoHeaderOrd8Aimd cur ok ≤ 16

end Autoprize
