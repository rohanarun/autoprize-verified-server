namespace Autoprize

def PW3cTraceparent4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PW3cTraceparent4Align sz ∧ PW3cTraceparent4Align sz % 1 = 0

end Autoprize
