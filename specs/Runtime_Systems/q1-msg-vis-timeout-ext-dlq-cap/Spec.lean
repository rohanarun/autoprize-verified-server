namespace Autoprize

def PQ1MsgVisTimeoutExt2ToDlq (attempts : Nat) : Bool := decide (300 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 300 ≤ a → PQ1MsgVisTimeoutExt2ToDlq a = true

end Autoprize
