namespace Autoprize

def PH2WindowOverflow5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 65535
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2WindowOverflow5DrrServe d pkt ≤ d + 65535

end Autoprize
