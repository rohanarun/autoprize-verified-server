namespace Autoprize

def PTls13TicketSteRot2Padded (n : Nat) : Nat := ((n + 60 - 1) / 60) * 60

def Statement : Prop :=
  ∀ n : Nat, n ≤ PTls13TicketSteRot2Padded n ∧ PTls13TicketSteRot2Padded n < n + 60

end Autoprize
