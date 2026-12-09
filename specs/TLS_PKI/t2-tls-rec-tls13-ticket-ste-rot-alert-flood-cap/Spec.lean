namespace Autoprize

def PTls13TicketSteRot8AlertOk (warns : Nat) : Bool := decide (warns < 60)

def Statement : Prop :=
  ∀ w : Nat, 60 ≤ w → PTls13TicketSteRot8AlertOk w = false

end Autoprize
