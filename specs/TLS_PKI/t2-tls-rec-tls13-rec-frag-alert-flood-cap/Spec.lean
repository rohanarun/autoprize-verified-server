namespace Autoprize

def PTls13RecFrag8AlertOk (warns : Nat) : Bool := decide (warns < 256)

def Statement : Prop :=
  ∀ w : Nat, 256 ≤ w → PTls13RecFrag8AlertOk w = false

end Autoprize
