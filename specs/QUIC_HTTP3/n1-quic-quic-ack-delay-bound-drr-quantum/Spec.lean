namespace Autoprize

def PQuicAckDelayBound5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 25
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicAckDelayBound5DrrServe d pkt ≤ d + 25

end Autoprize
