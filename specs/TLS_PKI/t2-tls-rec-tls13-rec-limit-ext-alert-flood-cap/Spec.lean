namespace Autoprize

def PTls13RecLimitExt8AlertOk (warns : Nat) : Bool := decide (warns < 64)

def Statement : Prop :=
  ∀ w : Nat, 64 ≤ w → PTls13RecLimitExt8AlertOk w = false

end Autoprize
