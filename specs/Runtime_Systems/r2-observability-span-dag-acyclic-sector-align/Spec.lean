namespace Autoprize

def PSpanDagAcyclic4Align (sz : Nat) : Nat := ((sz + 1 - 1) / 1) * 1

def Statement : Prop :=
  ∀ sz : Nat, sz ≤ PSpanDagAcyclic4Align sz ∧ PSpanDagAcyclic4Align sz % 1 = 0

end Autoprize
