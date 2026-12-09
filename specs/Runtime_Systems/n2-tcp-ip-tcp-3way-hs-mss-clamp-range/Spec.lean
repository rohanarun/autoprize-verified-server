namespace Autoprize

def PTcp3wayHs8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcp3wayHs8Clamp v lo hi ∧ PTcp3wayHs8Clamp v lo hi ≤ hi

end Autoprize
