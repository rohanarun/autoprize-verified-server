namespace Autoprize

def PQuicCubicCwnd7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicCubicCwnd7Pick l1 l2 ≤ l1 ∧ PQuicCubicCwnd7Pick l1 l2 ≤ l2 ∧
    (PQuicCubicCwnd7Pick l1 l2 = l1 ∨ PQuicCubicCwnd7Pick l1 l2 = l2)

end Autoprize
