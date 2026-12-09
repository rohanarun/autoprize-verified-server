namespace Autoprize

def PArpCacheTtl1Advance (highest seq : Nat) : Nat := max highest seq

def Statement : Prop :=
  ∀ h s1 s2 : Nat,
    h ≤ PArpCacheTtl1Advance (PArpCacheTtl1Advance h s1) s2 ∧
    s1 ≤ PArpCacheTtl1Advance (PArpCacheTtl1Advance h s1) s2 ∧
    s2 ≤ PArpCacheTtl1Advance (PArpCacheTtl1Advance h s1) s2

end Autoprize
