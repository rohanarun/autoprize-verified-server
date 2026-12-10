namespace Autoprize

def PQ1MsgVisTimeoutExt5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 300)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 300 < now → PQ1MsgVisTimeoutExt5Fresh now ts = false

end Autoprize
