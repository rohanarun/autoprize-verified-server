namespace Autoprize

def PH2PriorityRfc92185DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 1
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2PriorityRfc92185DrrServe d pkt ≤ d + 1

end Autoprize
