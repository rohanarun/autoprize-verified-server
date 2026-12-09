namespace Autoprize

def PQuicMaxStreamData5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 2048
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicMaxStreamData5DrrServe d pkt ≤ d + 2048

end Autoprize
