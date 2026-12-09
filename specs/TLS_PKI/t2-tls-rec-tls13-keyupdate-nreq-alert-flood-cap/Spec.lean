namespace Autoprize

def PTls13KeyupdateNreq8AlertOk (warns : Nat) : Bool := decide (warns < 1)

def Statement : Prop :=
  ∀ w : Nat, 1 ≤ w → PTls13KeyupdateNreq8AlertOk w = false

end Autoprize
