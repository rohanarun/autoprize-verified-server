namespace Autoprize

def PQuicStreamFinSize7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicStreamFinSize7Pick l1 l2 ≤ l1 ∧ PQuicStreamFinSize7Pick l1 l2 ≤ l2 ∧
    (PQuicStreamFinSize7Pick l1 l2 = l1 ∨ PQuicStreamFinSize7Pick l1 l2 = l2)

end Autoprize
