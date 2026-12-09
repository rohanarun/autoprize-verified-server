namespace Autoprize

def PQuicPathChallenge7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PQuicPathChallenge7Pick l1 l2 ≤ l1 ∧ PQuicPathChallenge7Pick l1 l2 ≤ l2 ∧
    (PQuicPathChallenge7Pick l1 l2 = l1 ∨ PQuicPathChallenge7Pick l1 l2 = l2)

end Autoprize
