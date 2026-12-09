namespace Autoprize

def PLbLocalityZone5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 10
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PLbLocalityZone5DrrServe d pkt ≤ d + 10

end Autoprize
