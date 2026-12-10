namespace Autoprize

def PO2HaFailCanaryWeightSum4Scale (desired lo hi : Nat) : Nat := min hi (max lo desired)

def Statement : Prop :=
  ∀ d lo hi : Nat, lo ≤ hi → lo ≤ PO2HaFailCanaryWeightSum4Scale d lo hi ∧ PO2HaFailCanaryWeightSum4Scale d lo hi ≤ hi

end Autoprize
