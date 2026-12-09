namespace Autoprize

def PLbWrrSmooth7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbWrrSmooth7Pick l1 l2 ≤ l1 ∧ PLbWrrSmooth7Pick l1 l2 ≤ l2 ∧
    (PLbWrrSmooth7Pick l1 l2 = l1 ∨ PLbWrrSmooth7Pick l1 l2 = l2)

end Autoprize
