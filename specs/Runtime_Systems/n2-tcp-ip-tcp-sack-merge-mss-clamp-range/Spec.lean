namespace Autoprize

def PTcpSackMerge8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpSackMerge8Clamp v lo hi ∧ PTcpSackMerge8Clamp v lo hi ≤ hi

end Autoprize
