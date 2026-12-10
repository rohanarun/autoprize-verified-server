namespace Autoprize

def PQ1MsgKafkaOffsetMono2ToDlq (attempts : Nat) : Bool := decide (1024 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 1024 ≤ a → PQ1MsgKafkaOffsetMono2ToDlq a = true

end Autoprize
