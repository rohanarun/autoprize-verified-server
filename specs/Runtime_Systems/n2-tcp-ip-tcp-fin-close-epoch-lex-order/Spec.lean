namespace Autoprize

def PTcpFinClose7OrderKey (epoch seq : Nat) : Nat := epoch * (121) + seq

def Statement : Prop :=
  ∀ e1 e2 s1 s2 : Nat, e1 < e2 → s1 ≤ 120 →
    PTcpFinClose7OrderKey e1 s1 < PTcpFinClose7OrderKey e2 s2

end Autoprize
