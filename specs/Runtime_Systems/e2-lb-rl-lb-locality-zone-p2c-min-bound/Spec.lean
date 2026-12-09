namespace Autoprize

def PLbLocalityZone7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PLbLocalityZone7Pick l1 l2 ≤ l1 ∧ PLbLocalityZone7Pick l1 l2 ≤ l2 ∧
    (PLbLocalityZone7Pick l1 l2 = l1 ∨ PLbLocalityZone7Pick l1 l2 = l2)

end Autoprize
