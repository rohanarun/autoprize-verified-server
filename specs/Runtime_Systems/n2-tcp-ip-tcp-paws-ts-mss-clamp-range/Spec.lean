namespace Autoprize

def PTcpPawsTs8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PTcpPawsTs8Clamp v lo hi ∧ PTcpPawsTs8Clamp v lo hi ≤ hi

end Autoprize
