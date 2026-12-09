namespace Autoprize

def PRlDrrDeficit7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlDrrDeficit7Pick l1 l2 ≤ l1 ∧ PRlDrrDeficit7Pick l1 l2 ≤ l2 ∧
    (PRlDrrDeficit7Pick l1 l2 = l1 ∨ PRlDrrDeficit7Pick l1 l2 = l2)

end Autoprize
