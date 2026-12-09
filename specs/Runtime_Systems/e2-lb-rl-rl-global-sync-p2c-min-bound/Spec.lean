namespace Autoprize

def PRlGlobalSync7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlGlobalSync7Pick l1 l2 ≤ l1 ∧ PRlGlobalSync7Pick l1 l2 ≤ l2 ∧
    (PRlGlobalSync7Pick l1 l2 = l1 ∨ PRlGlobalSync7Pick l1 l2 = l2)

end Autoprize
