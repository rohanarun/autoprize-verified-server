namespace Autoprize

def PTls130rttBloom8AlertOk (warns : Nat) : Bool := decide (warns < 32)

def Statement : Prop :=
  ∀ w : Nat, 32 ≤ w → PTls130rttBloom8AlertOk w = false

end Autoprize
