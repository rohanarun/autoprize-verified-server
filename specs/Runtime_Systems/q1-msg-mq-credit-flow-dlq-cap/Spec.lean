namespace Autoprize

def PQ1MsgMqCreditFlow2ToDlq (attempts : Nat) : Bool := decide (256 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 256 ≤ a → PQ1MsgMqCreditFlow2ToDlq a = true

end Autoprize
