namespace Autoprize

def PRlCodelSojourn5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 5
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PRlCodelSojourn5DrrServe d pkt ≤ d + 5

end Autoprize
