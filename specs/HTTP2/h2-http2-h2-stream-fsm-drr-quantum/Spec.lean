namespace Autoprize

def PH2StreamFsm5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 1
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2StreamFsm5DrrServe d pkt ≤ d + 1

end Autoprize
