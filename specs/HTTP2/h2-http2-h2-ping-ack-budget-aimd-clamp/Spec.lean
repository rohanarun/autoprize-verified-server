namespace Autoprize

def PH2PingAckBudget8Aimd (cur : Nat) (ok : Bool) : Nat :=
  if ok then min (cur + 1) 64 else max (cur / 2) 1

def Statement : Prop :=
  ∀ cur : Nat, ∀ ok : Bool, 1 ≤ cur → cur ≤ 64 →
    1 ≤ PH2PingAckBudget8Aimd cur ok ∧ PH2PingAckBudget8Aimd cur ok ≤ 64

end Autoprize
