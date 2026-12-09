namespace Autoprize

def PLbP2cQueue5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 2
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PLbP2cQueue5DrrServe d pkt ≤ d + 2

end Autoprize
