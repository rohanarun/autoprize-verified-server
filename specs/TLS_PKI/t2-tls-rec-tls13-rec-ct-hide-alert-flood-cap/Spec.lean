namespace Autoprize

def PTls13RecCtHide8AlertOk (warns : Nat) : Bool := decide (warns < 1)

def Statement : Prop :=
  ∀ w : Nat, 1 ≤ w → PTls13RecCtHide8AlertOk w = false

end Autoprize
