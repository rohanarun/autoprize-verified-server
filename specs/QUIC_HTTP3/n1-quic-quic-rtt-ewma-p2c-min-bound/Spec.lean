namespace Autoprize

def PQuicRttEwma7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicRttEwma7Pick l1 l2 ≤ l1 ∧ PQuicRttEwma7Pick l1 l2 ≤ l2 ∧
    (PQuicRttEwma7Pick l1 l2 = l1 ∨ PQuicRttEwma7Pick l1 l2 = l2)

end Autoprize
