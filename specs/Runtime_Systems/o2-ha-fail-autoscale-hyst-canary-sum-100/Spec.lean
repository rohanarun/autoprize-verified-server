namespace Autoprize

def PO2HaFailAutoscaleHyst2Split (w : Nat) : Nat × Nat := (100 - min w 100, min w 100)

def Statement : Prop :=
  ∀ w : Nat, (PO2HaFailAutoscaleHyst2Split w).1 + (PO2HaFailAutoscaleHyst2Split w).2 = 100

end Autoprize
