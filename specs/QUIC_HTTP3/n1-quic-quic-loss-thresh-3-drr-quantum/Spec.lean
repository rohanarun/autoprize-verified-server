namespace Autoprize

def PQuicLossThresh35DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 3
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicLossThresh35DrrServe d pkt ≤ d + 3

end Autoprize
