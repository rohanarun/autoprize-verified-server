namespace Autoprize

def PQ1MsgKafkaHwmBound2ToDlq (attempts : Nat) : Bool := decide (1024 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 1024 ≤ a → PQ1MsgKafkaHwmBound2ToDlq a = true

end Autoprize
