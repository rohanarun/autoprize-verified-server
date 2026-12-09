namespace Autoprize

def PRlWfqFinish7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlWfqFinish7Pick l1 l2 ≤ l1 ∧ PRlWfqFinish7Pick l1 l2 ≤ l2 ∧
    (PRlWfqFinish7Pick l1 l2 = l1 ∨ PRlWfqFinish7Pick l1 l2 = l2)

end Autoprize
