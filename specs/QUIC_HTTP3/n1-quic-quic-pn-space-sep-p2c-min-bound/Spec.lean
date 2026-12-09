namespace Autoprize

def PQuicPnSpaceSep7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicPnSpaceSep7Pick l1 l2 ≤ l1 ∧ PQuicPnSpaceSep7Pick l1 l2 ≤ l2 ∧
    (PQuicPnSpaceSep7Pick l1 l2 = l1 ∨ PQuicPnSpaceSep7Pick l1 l2 = l2)

end Autoprize
