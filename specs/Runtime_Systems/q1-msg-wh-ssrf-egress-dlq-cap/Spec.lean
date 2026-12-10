namespace Autoprize

def PQ1MsgWhSsrfEgress2ToDlq (attempts : Nat) : Bool := decide (16 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 16 ≤ a → PQ1MsgWhSsrfEgress2ToDlq a = true

end Autoprize
