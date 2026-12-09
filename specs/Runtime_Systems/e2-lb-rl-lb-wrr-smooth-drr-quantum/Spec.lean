namespace Autoprize

def PLbWrrSmooth5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 5
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PLbWrrSmooth5DrrServe d pkt ≤ d + 5

end Autoprize
