namespace Autoprize

def PQuicMaxData7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicMaxData7Pick l1 l2 ≤ l1 ∧ PQuicMaxData7Pick l1 l2 ≤ l2 ∧
    (PQuicMaxData7Pick l1 l2 = l1 ∨ PQuicMaxData7Pick l1 l2 = l2)

end Autoprize
