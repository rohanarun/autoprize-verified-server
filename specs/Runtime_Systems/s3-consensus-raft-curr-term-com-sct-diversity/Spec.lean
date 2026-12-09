namespace Autoprize

def PRaftCurrTermCom4QuorumMet (ops : Nat) : Bool := decide (3 ≤ ops)

def Statement : Prop :=
  ∀ ops : Nat, PRaftCurrTermCom4QuorumMet ops = true → ops + 1 > 3

end Autoprize
