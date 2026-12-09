namespace Autoprize

def PTls13TicketSteRot0Chunk (rem : Nat) : Nat := min rem 3600

def Statement : Prop :=
  ∀ rem : Nat, 0 < rem → 0 < PTls13TicketSteRot0Chunk rem ∧ PTls13TicketSteRot0Chunk rem ≤ 3600 ∧ PTls13TicketSteRot0Chunk rem ≤ rem

end Autoprize
