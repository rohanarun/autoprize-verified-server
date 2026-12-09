namespace Autoprize

def PTcpEcnCwr8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpEcnCwr8Clamp v lo hi ∧ PTcpEcnCwr8Clamp v lo hi ≤ hi

end Autoprize
