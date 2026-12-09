namespace Autoprize

def PQuicCidRetire7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicCidRetire7Pick l1 l2 ≤ l1 ∧ PQuicCidRetire7Pick l1 l2 ≤ l2 ∧
    (PQuicCidRetire7Pick l1 l2 = l1 ∨ PQuicCidRetire7Pick l1 l2 = l2)

end Autoprize
