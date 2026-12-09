namespace Autoprize

def PQuicStreamFinSize5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 1024
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicStreamFinSize5DrrServe d pkt ≤ d + 1024

end Autoprize
