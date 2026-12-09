namespace Autoprize

def PH2MaxFrameSize5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 16384
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2MaxFrameSize5DrrServe d pkt ≤ d + 16384

end Autoprize
