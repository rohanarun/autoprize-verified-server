namespace Autoprize

def PRlGlobalSync5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 250
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PRlGlobalSync5DrrServe d pkt ≤ d + 250

end Autoprize
