namespace Autoprize

def PQ1MsgAckQuorumIsr2ToDlq (attempts : Nat) : Bool := decide (5 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 5 ≤ a → PQ1MsgAckQuorumIsr2ToDlq a = true

end Autoprize
