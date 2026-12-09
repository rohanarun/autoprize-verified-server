namespace Autoprize

def PH2HpackDynEvict5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 32
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2HpackDynEvict5DrrServe d pkt ≤ d + 32

end Autoprize
