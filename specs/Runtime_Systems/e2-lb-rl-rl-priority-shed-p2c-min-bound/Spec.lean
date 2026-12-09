namespace Autoprize

def PRlPriorityShed7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlPriorityShed7Pick l1 l2 ≤ l1 ∧ PRlPriorityShed7Pick l1 l2 ≤ l2 ∧
    (PRlPriorityShed7Pick l1 l2 = l1 ∨ PRlPriorityShed7Pick l1 l2 = l2)

end Autoprize
