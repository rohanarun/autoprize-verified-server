namespace Autoprize

def PQ1MsgLogCompactTomb2ToDlq (attempts : Nat) : Bool := decide (1024 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 1024 ≤ a → PQ1MsgLogCompactTomb2ToDlq a = true

end Autoprize
