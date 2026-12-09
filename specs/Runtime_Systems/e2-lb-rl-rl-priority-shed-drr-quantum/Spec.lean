namespace Autoprize

def PRlPriorityShed5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 10
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PRlPriorityShed5DrrServe d pkt ≤ d + 10

end Autoprize
