namespace Autoprize

def PQuicPtoBackoff5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 100
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicPtoBackoff5DrrServe d pkt ≤ d + 100

end Autoprize
