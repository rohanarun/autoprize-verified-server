namespace Autoprize

def PQuicDplpmtudProbe7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicDplpmtudProbe7Pick l1 l2 ≤ l1 ∧ PQuicDplpmtudProbe7Pick l1 l2 ≤ l2 ∧
    (PQuicDplpmtudProbe7Pick l1 l2 = l1 ∨ PQuicDplpmtudProbe7Pick l1 l2 = l2)

end Autoprize
