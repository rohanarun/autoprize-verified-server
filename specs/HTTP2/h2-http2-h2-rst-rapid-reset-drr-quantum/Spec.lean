namespace Autoprize

def PH2RstRapidReset5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 10
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2RstRapidReset5DrrServe d pkt ≤ d + 10

end Autoprize
