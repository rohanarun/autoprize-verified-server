namespace Autoprize

def PQ1MsgWhSsrfEgress5Fresh (now ts : Nat) : Bool := decide (ts ≤ now ∧ now - ts ≤ 16)

def Statement : Prop :=
  ∀ now ts : Nat, ts + 16 < now → PQ1MsgWhSsrfEgress5Fresh now ts = false

end Autoprize
