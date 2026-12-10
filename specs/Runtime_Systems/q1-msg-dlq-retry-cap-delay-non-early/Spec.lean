namespace Autoprize

def PQ1MsgDlqRetryCap8Due (now dueAt : Nat) : Bool := decide (dueAt ≤ now)

def Statement : Prop :=
  ∀ now due : Nat, now < due → PQ1MsgDlqRetryCap8Due now due = false

end Autoprize
