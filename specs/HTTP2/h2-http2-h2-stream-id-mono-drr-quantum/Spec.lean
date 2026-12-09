namespace Autoprize

def PH2StreamIdMono5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 2
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PH2StreamIdMono5DrrServe d pkt ≤ d + 2

end Autoprize
