namespace Autoprize

def PQuicPathChallenge5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 1
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicPathChallenge5DrrServe d pkt ≤ d + 1

end Autoprize
