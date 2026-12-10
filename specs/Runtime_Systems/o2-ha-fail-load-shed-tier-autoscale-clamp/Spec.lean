namespace Autoprize

def PO2HaFailLoadShedTier4Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailLoadShedTier4Scale d lo hi ∧ PO2HaFailLoadShedTier4Scale d lo hi ≤ hi

end Autoprize
