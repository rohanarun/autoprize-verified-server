namespace Autoprize

def PTls130rttStrike8AlertOk (warns : Nat) : Bool := decide (warns < 16)

def Statement : Prop :=
  ∀ w : Nat, 16 ≤ w → PTls130rttStrike8AlertOk w = false

end Autoprize
