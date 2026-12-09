namespace Autoprize

def PPromLabelCard4Align (sz : Nat) : Nat := ((sz + 10 - 1) / 10) * 10

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PPromLabelCard4Align sz ∧ PPromLabelCard4Align sz % 10 = 0

end Autoprize
