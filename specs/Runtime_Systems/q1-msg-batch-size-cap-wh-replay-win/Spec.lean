namespace Autoprize

def PQ1MsgBatchSizeCap5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 1048576)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 1048576 < now → PQ1MsgBatchSizeCap5Fresh now ts = false

end Autoprize
