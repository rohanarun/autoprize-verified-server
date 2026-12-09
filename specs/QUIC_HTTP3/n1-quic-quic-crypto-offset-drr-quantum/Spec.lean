namespace Autoprize

def PQuicCryptoOffset5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 512
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PQuicCryptoOffset5DrrServe d pkt ≤ d + 512

end Autoprize
