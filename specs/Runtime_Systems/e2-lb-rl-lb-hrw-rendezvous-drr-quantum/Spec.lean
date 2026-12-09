namespace Autoprize

def PLbHrwRendezvous5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 8
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PLbHrwRendezvous5DrrServe d pkt ≤ d + 8

end Autoprize
