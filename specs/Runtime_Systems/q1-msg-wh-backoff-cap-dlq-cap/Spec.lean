namespace Autoprize

def PQ1MsgWhBackoffCap2ToDlq (attempts : Nat) : Bool := decide (3600 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 3600 ≤ a → PQ1MsgWhBackoffCap2ToDlq a = true

end Autoprize
