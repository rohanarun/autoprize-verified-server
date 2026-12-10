namespace Autoprize

def PQ1MsgBatchSizeCap2ToDlq (attempts : Nat) : Bool := decide (1048576 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 1048576 ≤ a → PQ1MsgBatchSizeCap2ToDlq a = true

end Autoprize
