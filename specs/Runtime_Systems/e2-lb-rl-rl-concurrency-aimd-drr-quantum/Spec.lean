namespace Autoprize

def PRlConcurrencyAimd5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 16
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PRlConcurrencyAimd5DrrServe d pkt ≤ d + 16

end Autoprize
