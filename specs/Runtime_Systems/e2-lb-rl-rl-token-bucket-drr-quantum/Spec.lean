namespace Autoprize

def PRlTokenBucket5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 50
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PRlTokenBucket5DrrServe d pkt ≤ d + 50

end Autoprize
