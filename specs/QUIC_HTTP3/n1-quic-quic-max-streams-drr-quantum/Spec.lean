namespace Autoprize

def PQuicMaxStreams5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 4
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicMaxStreams5DrrServe d pkt ≤ d + 4

end Autoprize
