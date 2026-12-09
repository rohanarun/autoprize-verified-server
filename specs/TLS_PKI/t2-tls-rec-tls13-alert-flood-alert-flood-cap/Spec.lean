namespace Autoprize

def PTls13AlertFlood8AlertOk (warns : Nat) : Bool := decide (warns < 4)

def Statement : Prop :=
  ∀ w : Nat, 4 ≤ w → PTls13AlertFlood8AlertOk w = false

end Autoprize
