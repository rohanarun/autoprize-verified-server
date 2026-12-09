namespace Autoprize

def PTls130rttMaxEarly8AlertOk (warns : Nat) : Bool := decide (warns < 128)

def Statement : Prop :=
  ∀ w : Nat, 128 ≤ w → PTls130rttMaxEarly8AlertOk w = false

end Autoprize
