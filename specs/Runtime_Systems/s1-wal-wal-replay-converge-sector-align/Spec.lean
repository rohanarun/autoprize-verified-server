namespace Autoprize

def PWalReplayConverge4Align (sz : Nat) : Nat := ((sz + 8 - 1) / 8) * 8

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PWalReplayConverge4Align sz ∧ PWalReplayConverge4Align sz % 8 = 0

end Autoprize
