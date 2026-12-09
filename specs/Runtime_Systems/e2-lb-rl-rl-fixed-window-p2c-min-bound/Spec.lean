namespace Autoprize

def PRlFixedWindow7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlFixedWindow7Pick l1 l2 ≤ l1 ∧ PRlFixedWindow7Pick l1 l2 ≤ l2 ∧
    (PRlFixedWindow7Pick l1 l2 = l1 ∨ PRlFixedWindow7Pick l1 l2 = l2)

end Autoprize
