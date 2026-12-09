namespace Autoprize

def PTcpWscaleShift8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpWscaleShift8Clamp v lo hi ∧ PTcpWscaleShift8Clamp v lo hi ≤ hi

end Autoprize
