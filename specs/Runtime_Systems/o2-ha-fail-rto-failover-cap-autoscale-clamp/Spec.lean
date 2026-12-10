namespace Autoprize

def PO2HaFailRtoFailoverCap4Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailRtoFailoverCap4Scale d lo hi ∧ PO2HaFailRtoFailoverCap4Scale d lo hi ≤ hi

end Autoprize
