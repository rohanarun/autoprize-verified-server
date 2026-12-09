namespace Autoprize

def PTls13TicketSteRot3Padded (n : Nat) : Nat := ((n + 60 - 1) / 60) * 60

def Statement : Prop :=
  ∀ n : Nat, PTls13TicketSteRot3Padded n % 60 = 0

end Autoprize
