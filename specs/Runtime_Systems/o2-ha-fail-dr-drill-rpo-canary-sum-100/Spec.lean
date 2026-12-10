namespace Autoprize

def PO2HaFailDrDrillRpo2Split (w : Nat) : Nat × Nat := (100 - min w 100, min w 100)

def Statement : Prop :=
  ∀ w : Nat, (PO2HaFailDrDrillRpo2Split w).1 + (PO2HaFailDrDrillRpo2Split w).2 = 100

end Autoprize
