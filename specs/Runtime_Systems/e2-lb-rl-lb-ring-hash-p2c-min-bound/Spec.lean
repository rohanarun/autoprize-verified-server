namespace Autoprize

def PLbRingHash7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbRingHash7Pick l1 l2 ≤ l1 ∧ PLbRingHash7Pick l1 l2 ≤ l2 ∧
    (PLbRingHash7Pick l1 l2 = l1 ∨ PLbRingHash7Pick l1 l2 = l2)

end Autoprize
