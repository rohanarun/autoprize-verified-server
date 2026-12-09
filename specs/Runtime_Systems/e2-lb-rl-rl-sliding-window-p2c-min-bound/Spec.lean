namespace Autoprize

def PRlSlidingWindow7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlSlidingWindow7Pick l1 l2 ≤ l1 ∧ PRlSlidingWindow7Pick l1 l2 ≤ l2 ∧
    (PRlSlidingWindow7Pick l1 l2 = l1 ∨ PRlSlidingWindow7Pick l1 l2 = l2)

end Autoprize
