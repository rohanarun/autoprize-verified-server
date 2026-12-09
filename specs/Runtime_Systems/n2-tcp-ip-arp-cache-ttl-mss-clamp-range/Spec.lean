namespace Autoprize

def PArpCacheTtl8Clamp (v lo hi : Nat) : Nat := min hi (max lo v)

def Statement : Prop :=
  ∀ v lo hi : Nat, lo ≤ hi →
    lo ≤ PArpCacheTtl8Clamp v lo hi ∧ PArpCacheTtl8Clamp v lo hi ≤ hi

end Autoprize
