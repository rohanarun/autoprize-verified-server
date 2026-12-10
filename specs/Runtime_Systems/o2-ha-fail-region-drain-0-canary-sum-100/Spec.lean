namespace Autoprize

def PO2HaFailRegionDrain02Split (w : Nat) : Nat × Nat := (100 - min w 100, min w 100)

def Statement : Prop :=
  ∀ w : Nat, (PO2HaFailRegionDrain02Split w).1 + (PO2HaFailRegionDrain02Split w).2 = 100

end Autoprize
