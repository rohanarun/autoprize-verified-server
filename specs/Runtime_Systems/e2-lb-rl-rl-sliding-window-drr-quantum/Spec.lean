namespace Autoprize

def PRlSlidingWindow5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 60
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PRlSlidingWindow5DrrServe d pkt ≤ d + 60

end Autoprize
