namespace Autoprize

def PQ1MsgDelayQueueDue5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 3600)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 3600 < now → PQ1MsgDelayQueueDue5Fresh now ts = false

end Autoprize
