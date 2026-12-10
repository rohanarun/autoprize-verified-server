namespace Autoprize

def PO2HaFailClockDriftBnd2Split (w : Nat) : Nat × Nat := (100 - min w 100, min w 100)

def Statement : Prop :=
  ∀ w : Nat, (PO2HaFailClockDriftBnd2Split w).1 + (PO2HaFailClockDriftBnd2Split w).2 = 100

end Autoprize
