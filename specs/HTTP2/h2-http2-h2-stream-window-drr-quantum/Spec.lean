namespace Autoprize

def PH2StreamWindow5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 16384
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2StreamWindow5DrrServe d pkt ≤ d + 16384

end Autoprize
