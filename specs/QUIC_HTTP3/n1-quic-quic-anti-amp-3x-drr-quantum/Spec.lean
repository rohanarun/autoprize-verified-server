namespace Autoprize

def PQuicAntiAmp3x5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 1200
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicAntiAmp3x5DrrServe d pkt ≤ d + 1200

end Autoprize
