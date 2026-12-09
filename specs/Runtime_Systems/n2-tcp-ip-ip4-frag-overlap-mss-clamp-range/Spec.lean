namespace Autoprize

def PIp4FragOverlap8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PIp4FragOverlap8Clamp v lo hi ∧ PIp4FragOverlap8Clamp v lo hi ≤ hi

end Autoprize
