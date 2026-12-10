namespace Autoprize

def PQ1MsgPriorityMqAge2ToDlq (attempts : Nat) : Bool := decide (16 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 16 ≤ a → PQ1MsgPriorityMqAge2ToDlq a = true

end Autoprize
