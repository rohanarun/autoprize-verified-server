namespace Autoprize

def PArpCacheTtl7OrderKey (epoch seq : Nat) : Nat := epoch * (301) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 300 →
    PArpCacheTtl7OrderKey e1 s1 < PArpCacheTtl7OrderKey e2 s2

end Autoprize
