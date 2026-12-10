namespace Autoprize

def PQ1MsgKafkaOffsetMono5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 1024)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 1024 < now → PQ1MsgKafkaOffsetMono5Fresh now ts = false

end Autoprize
