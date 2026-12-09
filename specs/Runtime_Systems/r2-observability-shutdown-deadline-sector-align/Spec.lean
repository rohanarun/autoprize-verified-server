namespace Autoprize

def PShutdownDeadline4Align (sz : Nat) : Nat := ((sz + 100 - 1) / 100) * 100

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PShutdownDeadline4Align sz ∧ PShutdownDeadline4Align sz % 100 = 0

end Autoprize
