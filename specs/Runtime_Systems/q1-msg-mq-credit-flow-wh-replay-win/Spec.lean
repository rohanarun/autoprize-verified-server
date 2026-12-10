namespace Autoprize

def PQ1MsgMqCreditFlow5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 256)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 256 < now → PQ1MsgMqCreditFlow5Fresh now ts = false

end Autoprize
