namespace Autoprize

def PEcmp5tupleHash8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PEcmp5tupleHash8Clamp v lo hi ∧ PEcmp5tupleHash8Clamp v lo hi ≤ hi

end Autoprize
