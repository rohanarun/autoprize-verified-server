namespace Autoprize

def PQ1MsgAckQuorumIsr5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 5)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 5 < now → PQ1MsgAckQuorumIsr5Fresh now ts = false

end Autoprize
