namespace Autoprize

def PTls13RecPad8AlertOk (warns : Nat) : Bool := decide (warns < 64)

def Statement : Prop :=
  ∀ w : Nat, 64 ≤ w → PTls13RecPad8AlertOk w = false

end Autoprize
