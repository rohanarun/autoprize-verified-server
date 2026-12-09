namespace Autoprize

def PH2ContinuationAtom5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 256
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2ContinuationAtom5DrrServe d pkt ≤ d + 256

end Autoprize
