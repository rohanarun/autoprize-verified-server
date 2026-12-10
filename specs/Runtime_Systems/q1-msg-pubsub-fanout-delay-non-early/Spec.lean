namespace Autoprize

def PQ1MsgPubsubFanout8Due (now dueAt : Nat) : Bool := decide (dueAt ≤ now)

def Statement : Prop :=
  ∀ now due : Nat, now < due → PQ1MsgPubsubFanout8Due now due = false

end Autoprize
