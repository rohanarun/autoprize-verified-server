namespace Autoprize

def PQ1MsgAckQuorumIsr8Due (now dueAt : Nat) : Bool := decide (dueAt ≤ now)

def Statement : Prop :=
  ∀ now due : Nat, now < due → PQ1MsgAckQuorumIsr8Due now due = false

end Autoprize
