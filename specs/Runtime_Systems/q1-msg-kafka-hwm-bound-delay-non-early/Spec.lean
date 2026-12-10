namespace Autoprize

def PQ1MsgKafkaHwmBound8Due (now dueAt : Nat) : Bool := decide (dueAt ≤ now)

def Statement : Prop :=
  ∀ now due : Nat, now < due → PQ1MsgKafkaHwmBound8Due now due = false

end Autoprize
