namespace Autoprize

def PQ1MsgDlqRetryCap2ToDlq (attempts : Nat) : Bool := decide (5 ≤ attempts)

def Statement : Prop :=
  ∀ a : Nat, 5 ≤ a → PQ1MsgDlqRetryCap2ToDlq a = true

end Autoprize
