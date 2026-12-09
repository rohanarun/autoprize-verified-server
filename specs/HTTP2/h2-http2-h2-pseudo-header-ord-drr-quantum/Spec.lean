namespace Autoprize

def PH2PseudoHeaderOrd5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 4
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2PseudoHeaderOrd5DrrServe d pkt ≤ d + 4

end Autoprize
