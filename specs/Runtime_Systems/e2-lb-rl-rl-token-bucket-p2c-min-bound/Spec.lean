namespace Autoprize

def PRlTokenBucket7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlTokenBucket7Pick l1 l2 ≤ l1 ∧ PRlTokenBucket7Pick l1 l2 ≤ l2 ∧
    (PRlTokenBucket7Pick l1 l2 = l1 ∨ PRlTokenBucket7Pick l1 l2 = l2)

end Autoprize
