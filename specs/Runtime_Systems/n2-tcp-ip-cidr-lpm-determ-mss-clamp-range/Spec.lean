namespace Autoprize

def PCidrLpmDeterm8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PCidrLpmDeterm8Clamp v lo hi ∧ PCidrLpmDeterm8Clamp v lo hi ≤ hi

end Autoprize
