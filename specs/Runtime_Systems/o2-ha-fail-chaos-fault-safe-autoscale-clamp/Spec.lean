namespace Autoprize

def PO2HaFailChaosFaultSafe4Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailChaosFaultSafe4Scale d lo hi ∧ PO2HaFailChaosFaultSafe4Scale d lo hi ≤ hi

end Autoprize
