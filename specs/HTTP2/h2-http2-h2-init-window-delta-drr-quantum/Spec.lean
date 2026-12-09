namespace Autoprize

def PH2InitWindowDelta5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 8192
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2InitWindowDelta5DrrServe d pkt ≤ d + 8192

end Autoprize
