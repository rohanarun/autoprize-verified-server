namespace Autoprize

def PDtls13DupFragDrop8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PDtls13DupFragDrop8Clamp v lo hi ∧ PDtls13DupFragDrop8Clamp v lo hi ≤ hi

end Autoprize
