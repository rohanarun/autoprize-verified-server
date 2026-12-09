namespace Autoprize

def PDtls13EpochWrap8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PDtls13EpochWrap8Clamp v lo hi ∧ PDtls13EpochWrap8Clamp v lo hi ≤ hi

end Autoprize
