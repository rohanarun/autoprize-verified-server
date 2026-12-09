namespace Autoprize

structure PTls13TicketSteRot9Pipe where
  sent : Nat
  pending : Nat

def PTls13TicketSteRot9Flush (p : PTls13TicketSteRot9Pipe) (k : Nat) : PTls13TicketSteRot9Pipe :=
  let take := min p.pending k
  { sent := p.sent + take, pending := p.pending - take }

def Statement : Prop :=
  ∀ p : PTls13TicketSteRot9Pipe, ∀ k : Nat,
    (PTls13TicketSteRot9Flush p k).sent + (PTls13TicketSteRot9Flush p k).pending = p.sent + p.pending

end Autoprize
