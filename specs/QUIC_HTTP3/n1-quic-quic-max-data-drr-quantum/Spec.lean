namespace Autoprize

def PQuicMaxData5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 4096
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicMaxData5DrrServe d pkt ≤ d + 4096

end Autoprize
