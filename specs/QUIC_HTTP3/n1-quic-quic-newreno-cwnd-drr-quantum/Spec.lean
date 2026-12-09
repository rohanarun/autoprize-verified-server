namespace Autoprize

def PQuicNewrenoCwnd5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 1200
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicNewrenoCwnd5DrrServe d pkt ≤ d + 1200

end Autoprize
