namespace Autoprize

def PQuicNewrenoCwnd7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicNewrenoCwnd7Pick l1 l2 ≤ l1 ∧ PQuicNewrenoCwnd7Pick l1 l2 ≤ l2 ∧
    (PQuicNewrenoCwnd7Pick l1 l2 = l1 ∨ PQuicNewrenoCwnd7Pick l1 l2 = l2)

end Autoprize
