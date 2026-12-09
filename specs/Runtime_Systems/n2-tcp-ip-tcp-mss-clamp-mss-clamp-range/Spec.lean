namespace Autoprize

def PTcpMssClamp8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpMssClamp8Clamp v lo hi ∧ PTcpMssClamp8Clamp v lo hi ≤ hi

end Autoprize
