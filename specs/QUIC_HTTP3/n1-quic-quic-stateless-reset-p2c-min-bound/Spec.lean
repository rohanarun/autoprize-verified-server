namespace Autoprize

def PQuicStatelessReset7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicStatelessReset7Pick l1 l2 ≤ l1 ∧ PQuicStatelessReset7Pick l1 l2 ≤ l2 ∧
    (PQuicStatelessReset7Pick l1 l2 = l1 ∨ PQuicStatelessReset7Pick l1 l2 = l2)

end Autoprize
