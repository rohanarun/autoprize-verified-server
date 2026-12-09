namespace Autoprize

def PQuicMaxStreams7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicMaxStreams7Pick l1 l2 ≤ l1 ∧ PQuicMaxStreams7Pick l1 l2 ≤ l2 ∧
    (PQuicMaxStreams7Pick l1 l2 = l1 ∨ PQuicMaxStreams7Pick l1 l2 = l2)

end Autoprize
