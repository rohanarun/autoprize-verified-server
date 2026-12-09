namespace Autoprize

def PQuicMaxStreamData7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicMaxStreamData7Pick l1 l2 ≤ l1 ∧ PQuicMaxStreamData7Pick l1 l2 ≤ l2 ∧
    (PQuicMaxStreamData7Pick l1 l2 = l1 ∨ PQuicMaxStreamData7Pick l1 l2 = l2)

end Autoprize
