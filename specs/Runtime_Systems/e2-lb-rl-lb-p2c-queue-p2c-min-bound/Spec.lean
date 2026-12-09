namespace Autoprize

def PLbP2cQueue7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbP2cQueue7Pick l1 l2 ≤ l1 ∧ PLbP2cQueue7Pick l1 l2 ≤ l2 ∧
    (PLbP2cQueue7Pick l1 l2 = l1 ∨ PLbP2cQueue7Pick l1 l2 = l2)

end Autoprize
