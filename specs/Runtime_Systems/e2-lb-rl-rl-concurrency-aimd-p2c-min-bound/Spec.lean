namespace Autoprize

def PRlConcurrencyAimd7Pick (load1 load2 : Nat) : Nat := min load1 load2

def Statement : Prop :=
  ∀ l1 l2 : Nat, PRlConcurrencyAimd7Pick l1 l2 ≤ l1 ∧ PRlConcurrencyAimd7Pick l1 l2 ≤ l2 ∧
    (PRlConcurrencyAimd7Pick l1 l2 = l1 ∨ PRlConcurrencyAimd7Pick l1 l2 = l2)

end Autoprize
