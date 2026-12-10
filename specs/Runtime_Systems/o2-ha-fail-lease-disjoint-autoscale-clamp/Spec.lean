namespace Autoprize

def PO2HaFailLeaseDisjoint4Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailLeaseDisjoint4Scale d lo hi ∧ PO2HaFailLeaseDisjoint4Scale d lo hi ≤ hi

end Autoprize
