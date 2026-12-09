namespace Autoprize

def PTls13ZeroCopyRing8AlertOk (warns : Nat) : Bool := decide (warns < 128)

def Statement : Prop :=
  ∀ w : Nat, 128 ≤ w → PTls13ZeroCopyRing8AlertOk w = false

end Autoprize
