namespace Autoprize

def PQ1MsgDelayQueueDue2ToDlq (attempts : Nat) : Bool := decide (3600 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 3600 ≤ a → PQ1MsgDelayQueueDue2ToDlq a = true

end Autoprize
