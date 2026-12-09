namespace Autoprize

def PTls13TicketSteRot1Chunk (rem : Nat) : Nat := min rem 3600

def Statement : Prop :=
  ∀ rem : Nat, PTls13TicketSteRot1Chunk rem + (rem - PTls13TicketSteRot1Chunk rem) = rem

end Autoprize
