namespace Autoprize

def PIp6ExtHdrChain8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PIp6ExtHdrChain8Clamp v lo hi ∧ PIp6ExtHdrChain8Clamp v lo hi ≤ hi

end Autoprize
