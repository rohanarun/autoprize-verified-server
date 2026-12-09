namespace Autoprize

def PPiiRedactScrub4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PPiiRedactScrub4Align sz ∧ PPiiRedactScrub4Align sz % 1 = 0

end Autoprize
