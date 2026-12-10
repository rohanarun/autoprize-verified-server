namespace Autoprize

def PO2HaFailDrDrillRpo4Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailDrDrillRpo4Scale d lo hi ∧ PO2HaFailDrDrillRpo4Scale d lo hi ≤ hi

end Autoprize
