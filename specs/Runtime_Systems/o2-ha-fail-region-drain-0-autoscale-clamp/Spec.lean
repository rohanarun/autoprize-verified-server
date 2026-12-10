namespace Autoprize

def PO2HaFailRegionDrain04Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailRegionDrain04Scale d lo hi ∧ PO2HaFailRegionDrain04Scale d lo hi ≤ hi

end Autoprize
