namespace Autoprize

def PLbMaglevPerm5DrrServe (deficit pkt : Nat) : Nat :=
  let budget := deficit + 64
  if pkt ≤ budget then budget - pkt else budget

def Statement : Prop :=
  ∀ d pkt : Nat, PLbMaglevPerm5DrrServe d pkt ≤ d + 64

end Autoprize
