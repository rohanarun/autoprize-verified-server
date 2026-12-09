namespace Autoprize

def PLbMaglevPerm7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbMaglevPerm7Pick l1 l2 ≤ l1 ∧ PLbMaglevPerm7Pick l1 l2 ≤ l2 ∧
    (PLbMaglevPerm7Pick l1 l2 = l1 ∨ PLbMaglevPerm7Pick l1 l2 = l2)

end Autoprize
